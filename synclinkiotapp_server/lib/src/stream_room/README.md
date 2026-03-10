# StreamRoom 串流房間

## 與 MQTT Telemetry 整合
- MQTT `devices/{authUserId}/telemetry`（type/sn/target/payload/ts，payload 僅測量參數）→ 寫入 DB
- MQTT `devices/{authUserId}/op` ← Client 呼叫 `sendDeviceOp` 轉發
- **依 `Device.authUserId` 推送**：查詢設備擁有者，推送到對應使用者的 stream
- 使用者登入後訂閱 `watchMyStream`，即可收到即時 telemetry（type: telemetry, sn, payloadJson）
- 綁定使用者：串流與登入帳號綁定，僅收到自己設備的訊息

## 功能
- **開設房間**：`createRoom(name?)` → 回傳房間與密鑰
- **加入房間**：`joinRoom(roomId, secretKey)` → 需密鑰正確
- **退出房間**：`leaveRoom(roomId)` → 退出後無法收訊
- **踢除成員**：`kickMember(roomId, targetMemberId)` → 僅開設者可執行
- **發送訊息**：`sendMessage(roomId, content, fileId?)` → 僅房內成員可發送，可附加圖片
- **即時串流**：`watchRoomMessages(roomId)` → Stream<StreamRoomMessage>
- **使用者串流**：`watchMyStream()` → Stream<UserStreamEvent>（登入後訂閱，接收 telemetry + heartbeat）
- **房間歷史**：`getRoomHistory(roomId, limit?, offset?)` → 分頁查詢歷史紀錄

## 檔案管理 (FileEndpoint)
- **createUpload**：建立上傳紀錄，回傳 StoredFile
- **getUploadDescriptionForFile**：取得上傳描述供 Client 上傳
- **verifyUpload**：驗證上傳完成
- **deleteFile**：刪除檔案
- **getFileUrl**：取得檔案 URL（房內檔案僅成員可取得）

## 圖片發送流程
1. `file.createUpload(roomId, filename, contentType)` → StoredFile
2. `file.getUploadDescriptionForFile(fileId)` → DirectFileUploadDescription
3. Client 使用 FileUploader 上傳
4. `file.verifyUpload(fileId)` → 驗證
5. `streamRoom.sendMessage(roomId, caption, fileId: fileId)` → 發送附圖訊息

## 部署步驟
```bash
cd synclinkiotapp
serverpod generate
serverpod create-migration
dart bin/main.dart --apply-migrations   # 在 synclinkiotapp_server 目錄
```

## 資料庫模型
- `stream_room`：房間（name, secretKey, creatorId）
- `stream_room_member`：成員（roomId, memberId, status: active|left|kicked）
- `stream_room_message`：訊息（roomId, senderId, content, fileId?, createdAt）
- `stored_file`：檔案（filename, contentType, storagePath, sizeBytes, uploadedById, roomId, createdAt）




// 開設房間
final room = await client.streamRoom.createRoom('我的房間');
final roomId = room!.id!;
final secretKey = room.secretKey;

// 其他用戶加入
await client.streamRoom.joinRoom(roomId, secretKey);

// 訂閱即時訊息
client.streamRoom.watchRoomMessages(roomId).listen((msg) {
  print('收到: ${msg.content}');
});

// 發送訊息
await client.streamRoom.sendMessage(roomId, 'Hello!');

// 開設者踢人
await client.streamRoom.kickMember(roomId, targetUserId);

// 退出房間
await client.streamRoom.leaveRoom(roomId);
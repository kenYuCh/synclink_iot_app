# 檔案管理模組

## 功能
- 上傳檔案（圖片等）
- 刪除檔案
- 取得檔案 URL

## 上傳流程
1. `createUpload(roomId, filename, contentType)` → StoredFile
2. `getUploadDescriptionForFile(fileId)` → DirectFileUploadDescription
3. Client: `FileUploader(description).upload(stream)`
4. `verifyUpload(fileId)` → 驗證上傳完成

## 與 Stream Room 整合
- 房內圖片：createUpload 時傳入 roomId
- 發送附圖：`streamRoom.sendMessage(roomId, caption, fileId: fileId)`
- 取得 URL：`getFileUrl(fileId)`（房內檔案僅成員可取得）




1. 系統定義階段 (Admin 預設)

在任何使用者買到設備前，管理員必須先在後台定義好「規格說明書」。

定義特徵 (DeviceFeatureName)：建立如 temp (°C, sensor), power (bool, actuator) 等基本組件。

定義產品 (Product)：建立型號 TH-001，並勾選它具備 temp 與 humi 功能。這決定了 App 未來如何呈現該設備的 UI。



2. 使用者發起與驗證 (App ↔ Server)

當使用者拿到實體設備，打開 App 開始綁定。

資訊獲取：使用者掃描設備上的 QR Code，取得 Model: TH-001 與 SN: XYZ123。

提交請求：App 呼叫 Serverpod 的 provisionDevice API。

核心驗證：

Server 檢查 TH-001 是否為合法產品。

Server 檢查 XYZ123 是否已被他人綁定。

憑證簽發：Server 在資料庫建立 Device 紀錄，並動態產生一組該設備專用的 MQTT 帳號 (Username) 與 加密金鑰 (Password)。









3. 實體寫入階段 (App ↔ Device)

這是你提到的「實體案場 Web Server」環節，目的是將雲端核發的憑證安全地塞進設備硬體裡。

建立本地連線：設備（如 ESP32）進入配網模式，發出一個臨時 Wi-Fi AP。使用者手機連上此 Wi-Fi。

存取 Web Server：App 存取設備內建的網頁（例如 http://192.168.4.1/config）。

傳輸資料：App 將以下資訊透過 Web 表單發送給設備：

Wi-Fi 資訊：案場的 SSID 與密碼。

MQTT 資訊：Server 剛核發的 MQTTS Host, User, Password, 以及專屬 Topic。

硬體儲存：設備將這些資訊存入 Non-Volatile Storage (NVS/Flash)，隨即自動重啟。








4. 啟用與上線 (Device ↔ Broker)

設備重啟後，不再發出 AP，而是主動連網。

握手連線：設備使用獲取的憑證，透過 MQTTS (Port 8883) 連向你的 Server。

狀態同步：連線成功後，設備對 devices/XYZ123/up 發送一則「Online」訊息。

App 呈現：Server 收到訊息，將資料庫中的設備狀態改為 online。使用者的 App 畫面上，該設備圖示變亮，並根據 Product 定義的 features 顯示溫度計或開關按鈕。







環節,處理方式
MQTT 帳密生成,由 Server 根據 SN + SecretSalt 進行 SHA256 雜湊，確保不可預測性。
資料隔離,每個設備只能發布到自己 ID 的 Topic，防止 A 設備控制 B 設備。
產品解耦,Product 修改描述或圖示時，所有關連的 Device 會自動同步 UI 表現。
安全性,憑證不經由公共網路傳播，而是由 App 透過點對點（Wi-Fi AP）直接寫入設備。





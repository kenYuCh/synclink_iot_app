1. MQTTs模組: 連線、訂閱、發布、監聽與接收資料。
    傳輸數據格式：
        {
            "type": "操作類型(telemery, op)",
            "sn": "設備序號",
            "target": "relay1",
            "payload": { // 只計算telemery -> key-value
                "durations": 100
            },
            "ts": "2026-02-15T10:00:00.000Z"
        }
2. 方案訂閱機制 (Subscription)：定義方案內容以及管理使用者當前的點數使用狀況與費用概率。
    費用是以測量點(key-value)一組來計算，故以下這個設備有三個key-value。
    例如某個設備有 temp, humidity, co2。共三個測量點，方案則可選： 
        一點10元/月：一點10元，一個月共10元 x 3 = 30元。
        一點8元/6月: 一點8元，6個月共48元 x 3 = 144元。
        一點6元/年:一點6元，一年共72元 x 3 = 216元。

3. 根據第二點需要綁定信用卡進行扣款，在註冊完帳號後，可以先進行綁定設備，但若沒有購買使用方案，是無法使用設備的(觀看數據、或操作設備)。購買使用方案時系統會自動計算多少key-value，並請你確認，確認後會進行扣款，後台驗證後，會回饋使用者購買成功。

4. 所以當以上都付費完畢後，mqtt 會正式訂閱資料，並監管數據包括資料庫等所有操作。

5. Rule規則引擎是整個平台的核心 (以下基本上都會使用到mqtt+stream)：
    a. Sensor Trigger: 可以根據使用者設定測量點高低點，去操作致動器設備(Actuator)開關。
        以下說明：氣溫高於32.5會開啟relay1以及關閉relay2, 濕度低於22.5會開啟relay2以及關閉relay1，若兩者不若兩者不大條件都會關閉。
        displayName: UI顯示名稱 (灑水自動控制)
        sensor option: 選擇 temp
        above operator: 大於
        above threshold: 32.5
        above actutor options: relay1
        under operator: 小於
        under threshold: 22.5
        under actutor options: relay2
        enable: true(若false則不會觸發灑水自動控制)
    b. Timers: 
        displayName: UI顯示名稱 (定時自動灑水)
        actutor options: relay1
        start time: 08:00 (HH:MM)
        stop time: 08:30
        duration: 120(秒)
        enable: true(若false則不會觸發灑水自動控制)
    c. Schefules(一週要做的事):
        displayName: UI顯示名稱 (定時自動灑水)
        actutor options: relay1
        schedule timer options(多選項):     
            週一 ~ 週日，每天都可單獨設定 start_time, stop_time, durations, interval, enable(false/true)
        enable: true(若false則不會觸發定時自動灑水)
    d. Manual Task(play/stop/pause):
        displayName: UI顯示名稱 (手動餵食)
        actutor options: relay1
        ramps: 10（可選, 若是pwm馬達可使用）
        durations: 30 (relay1開啟30秒後關閉)
        enable: true(若false則不會觸發手動餵食)

6. Activity(BottomNavBar)：
    a. 會有 Rule測量點觸發通以及Rule操作訊息。


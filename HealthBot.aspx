<%@ Page Language="C#" AutoEventWireup="true" CodeFile="HealthBot.aspx.cs" Inherits="HealthBot" %>

<!DOCTYPE html>
<html>
<head>
    <title>Health Chatbot</title>

    <!-- jQuery (only for UI, NOT for AJAX) -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

    <style>
        body {
            background: #f2f4f7;
            font-family: "Segoe UI", Arial;
        }

        .chat-container {
            width: 420px;
            margin: 30px auto;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 2px 12px rgba(0,0,0,.15);
            display: flex;
            flex-direction: column;
        }

        .chat-header {
            background: #0078d7;
            color: #fff;
            padding: 14px;
            font-size: 18px;
            border-radius: 10px 10px 0 0;
            text-align: center;
        }

        .chat-body {
            padding: 15px;
            height: 350px;
            overflow-y: auto;
            background: #e5edf5;
        }

        .msg {
            max-width: 75%;
            padding: 10px 14px;
            margin-bottom: 10px;
            border-radius: 18px;
            clear: both;
            line-height: 1.4;
            font-size: 14px;
        }

        .bot {
            background: #ffffff;
            float: left;
            border-top-left-radius: 4px;
        }

        .user {
            background: #0078d7;
            color: #fff;
            float: right;
            border-top-right-radius: 4px;
        }

        .chat-footer {
            display: flex;
            padding: 10px;
            border-top: 1px solid #ddd;
        }

        .chat-footer input {
            flex: 1;
            padding: 8px;
            border-radius: 20px;
            border: 1px solid #ccc;
            outline: none;
        }

        .chat-footer button {
            margin-left: 10px;
            padding: 8px 16px;
            background: #0078d7;
            border: none;
            border-radius: 20px;
            color: white;
            cursor: pointer;
        }

        .chat-footer button:hover {
            background: #005fa3;
        }
    </style>
</head>
<body>

<form id="form1" runat="server">

<!-- VERY IMPORTANT FOR PageMethods -->
<asp:ScriptManager ID="ScriptManager1" runat="server" EnablePageMethods="true" />

<div class="chat-container">
    <div class="chat-header">🩺 Health Assistant</div>

    <div class="chat-body" id="chat"></div>

    <div class="chat-footer">
        <input type="text" id="msg" placeholder="Type your message..." />
        <button type="button" onclick="send()">Send</button>
    </div>
</div>

</form>

    <script>
        $(function () {
            addBot("Hello 👋 I'm your health assistant. How can I help you today?");

            $("#msg").keypress(function (e) {
                if (e.which === 13) {
                    send();
                    return false;
                }
            });
        });

        function send() {
            var text = $("#msg").val();
            if (!text.trim()) return;

            addUser(text);
            $("#msg").val("");

            // ✅ WEB FORMS CORRECT WAY
            PageMethods.SendMessage(
                text,
                function (res) { // SUCCESS
                    if (res && res.length > 0) {
                        res.forEach(function (m) {
                            addBot(m.Message);
                        });
                    }
                },
                function (err) { // ERROR
                    addBot("Server error: " + err.get_message());
                }
            );
        }

        function addBot(text) {
            $("#chat").append('<div class="msg bot">' + text + '</div>');
            scrollDown();
        }

        function addUser(text) {
            $("#chat").append('<div class="msg user">' + text + '</div>');
            scrollDown();
        }

        function scrollDown() {
            var chat = document.getElementById("chat");
            chat.scrollTop = chat.scrollHeight;
        }
    </script>

</body>
</html>
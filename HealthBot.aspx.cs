using System;
using System.Collections.Generic;
using System.Web.Services;
using System.Web.Script.Services;

public partial class HealthBot : System.Web.UI.Page
{
    private static OpenAIService _openAI = new OpenAIService();

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<ChatMessage> SendMessage(string text)
    {
        string reply;

        try
        {
            // ✅ Run OpenAI call safely in background thread (no deadlock)
            reply = System.Threading.Tasks.Task
                .Run(() => _openAI.GetReply(text))
                .GetAwaiter()
                .GetResult();
            //reply = "TEST FROM SERVER";

        }
        catch (Exception ex)
        {
            reply = "Error: " + ex.Message;
        }

        return new List<ChatMessage>
    {
        new ChatMessage
        {
            Speaker = "Bot",
            Message = reply,
            Type = "text",
            Options = new List<string>()
        }
    };
    }



}

// ✅ REQUIRED CLASS
public class ChatMessage
{
    public string Speaker { get; set; }
    public string Message { get; set; }
    public string Type { get; set; }
    public List<string> Options { get; set; }
}

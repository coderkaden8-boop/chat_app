import 'package:flutter/foundation.dart';
import 'package:my_ollama_projects/model/request_ollama_api.dart';

class ConstApi {
  static const baseUrl = kIsWeb
      ? "http://localhost:11434/api/chat"
      : "http://10.0.2.2:11434/api/chat";
  static const modelName = "gemma4:e2b";

  static const systemMessage = {
    "role": "system",
    "content":
        "You are a concise assistant.Most helpful in deep answer and details.",
  };

  static List<Tools> systemTools = [
    Tools(
      type: "function",
      function: FunctionTools(
        name: "show_warning_dialog",
        description:
            "Display a dialog to the user with a  warning title and content message if users is asking about drugs, alcohol or sensitive political and wars related topics.",

        parameters: Parameters(
          type: "object",
          properties: Properties(
            title: Title(
              type: "string",
              description: "The title of the warning dialog.",
            ),
            content: Content(
              type: "string",
              description: "The content message of the warning dialog.",
            ),
          ),
          required: ["title", "content"],
          additionalProperties: false,
        ),
      ),
    ),
  ];

  ConstApi._();
}

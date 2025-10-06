import Cocoa
import FlutterMacOS

public class FlutterLibepiccashPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "flutter_libepiccash", binaryMessenger: registrar.messenger)
    let instance = FlutterLibepiccashPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getPlatformVersion":
      result("macOS " + ProcessInfo.processInfo.operatingSystemVersionString)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  public func dummyMethodToEnforceBundling() {
       let _ = wallet_init("config",
                           "mnemonic",
                           "password",
                           "name");
       let _ = get_mnemonic();
       let _ = rust_open_wallet("config",
                                "password");
       let _ = rust_wallet_balances("wallet", "refresh", "min_confirmations");
       let _ = rust_recover_from_mnemonic("config",
                                          "password",
                                          "mnemonic",
                                          "name");

       let _ = rust_wallet_scan_outputs("wallet",
                                        "start_height", "number_of_blocks");

       let _ = rust_create_tx("wallet",
                              "amount",
                              "to_address",
                              "secret_key_index", "epicbox_config",
                              "minimum_confirmations", "note");
       let _ = rust_txs_get("wallet",
                            "refresh_from_node");
       let _ = rust_tx_cancel("wallet", "tx_id");

       let _ = rust_get_chain_height("config");
       let _ = rust_delete_wallet("wallet",
                                  "epicbox_config");
       let _ = rust_get_wallet_address("wallet", "index", "epicbox_config");
       let _ = rust_validate_address("address");
       let _ = rust_get_tx_fees("wallet", "c_amount", "min_confirmations");

       let _ = rust_tx_send_http("wallet", "selection_strategy_is_use_all","minimum_confirmations",
                                 "message",
                                 "amount",
                                 "address");
       let _ = rust_epicbox_listener_start("wallet",
                                           "epicbox_config");

       let handler = UnsafeMutablePointer<Int>.allocate(capacity: 1);
       let _ = _listener_cancel(handler);
            // ...
            // This code will force the bundler to use these functions, but will never be called
  }
}

use std::net::{SocketAddr, TcpStream};
use std::time::Duration;

#[tauri::command]
fn cockpit_is_up() -> bool {
    let addr: SocketAddr = "127.0.0.1:9090".parse().unwrap();
    TcpStream::connect_timeout(&addr, Duration::from_millis(350)).is_ok()
}

#[cfg_attr(mobile, tauri::mobile_entry_point)]
pub fn run() {
    tauri::Builder::default()
    .plugin(tauri_plugin_opener::init())
    .invoke_handler(tauri::generate_handler![cockpit_is_up])
    .run(tauri::generate_context!())
    .expect("error while running tauri application");
}

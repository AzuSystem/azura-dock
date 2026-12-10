/// The bridge definition for our QObject
#[cxx_qt::bridge]
pub mod qobject {

    unsafe extern "C++" {
        include!("cxx-qt-lib/qstring.h");
        /// An alias to the QString type
        type QString = cxx_qt_lib::QString;
    }

    extern "RustQt" {
        // The QObject definition
        // We tell CXX-Qt that we want a QObject class with the name MyObject
        // based on the Rust struct MyObjectRust.
        #[qobject]
        #[qml_element]
    	#[qproperty(QString, current_system_volume, cxx_name = "currentSystemVolume")] // took forever to figure out cxx_name exists...arghhhhh--
        type PinnedList = super::PinnedListRust;

        #[qinvokable]
        #[cxx_name = "refreshVolume"]
        fn refresh_volume(self: Pin<&mut PinnedList>) -> QString;

        #[qinvokable]
        #[cxx_name = "fetchPinnedJSON"]
        fn fetch_pinned_json(self: &PinnedList) -> QString;

        #[qinvokable]
        #[cxx_name = "fetchAllAppsJSON"]
        fn fetch_all_apps_json(self: &PinnedList) -> QString;
        
        #[qinvokable]
        #[cxx_name = "fetchRecentsJSON"]
        fn fetch_recents_json(self: &PinnedList) -> QString;       

        #[qinvokable]
        #[cxx_name = "fetchPinnedDock"]
        fn fetch_pinned_dock(self: &PinnedList) -> QString;
        
        #[qinvokable]
        #[cxx_name = "writePinnedModel"]
        fn write_pinned(self: &PinnedList, json_str: &QString);     
        
        #[qinvokable]
        #[cxx_name = "launchEntry"]
        fn launch_entry(self: &PinnedList, exec: &QString, json: &QString);       

        #[qinvokable]
        #[cxx_name = "launchEntryNoRecents"]
        fn launch_entry_norecents(self: &PinnedList, exec: &QString);   
    }

    impl cxx_qt::Threading for PinnedList {}

}

use core::pin::Pin;
use cxx_qt_lib::QString;
use cxx_qt::Threading;
use directories::BaseDirs;
use std::fs;
use std::path::Path;
use freedesktop_icons;
use freedesktop_desktop_entry::DesktopEntry;
use serde::Serialize;
use volumecontrol_linux::AudioDevice;
use volumecontrol_core::AudioDevice as _;

// #[derive(Default)]
pub struct PinnedListRust {
    current_system_volume: QString,
}

/// The Rust struct for the QObject
#[derive(Clone, Serialize)]
struct AppIcon {
    name: String,
    icon: String,
    path: String,
}

impl Default for PinnedListRust {
    fn default() -> Self {
        let current_volume = match AudioDevice::from_default() {
            Ok(device) => {
                println!("{device}");  // e.g. "Built-in Audio (alsa_output.pci-…)"
                match device.get_vol() {
                    Ok(volume) => {
                        // println!("Current volume: {volume}%",);
                        QString::from(&volume.to_string())
                    }
                    Err(error) => {
                        // eprintln!("Failed to get volume :( -> {error}");
                        QString::from("-1") // internally, it inteprets this as no audio
                    }
                }
            }
            Err(error) => {
                // eprintln!("Failed to get audio device... :( -> {error}");
                QString::from("-1") // internally, it'll inteprets this as no audio                
            }
        };


        Self {
            // current_system_volume: QString::from(.as_str()).
            // current_system_volume: self.as_mut().set_current_system_volume(QString::from(device.get_vol()))
            current_system_volume: current_volume
        }
    }
}

impl qobject::PinnedList {
    // i think im jus dumb actually
    // pub fn fetch_pinned_json(&self) -> QString {
    //     let mut icons: Vec<AppIcon> = Vec::new();

    //     if let Some(config_dir) = BaseDirs::new().map(|dir| dir.config_dir().to_path_buf()) {
    //         let startmenu_dir = config_dir.join("AzuraDE/StartMenu");
    //         let pinned_dir = Path::new(&startmenu_dir);
            
    //             for entry in fs::read_dir(pinned_dir).unwrap() {
    //                 let entry = entry.unwrap();
    //                 if entry.path().extension().is_some_and(|ext|ext == "desktop") {
    //                     let file = DesktopEntry::from_path(entry.path(), None::<&[&str]>).unwrap();

    //                     let file_name = file.name(&["en"]).unwrap_or_default().to_string();
    //                     let file_icon = freedesktop_icons::lookup(file.icon().unwrap_or_default().to_string().as_str())
    //                         .with_size(64)
    //                         .find()
    //                         .map(|path|path.to_string_lossy().into_owned())
    //                         .unwrap_or_else(|| "qrc:/assets/unknown.svg".to_string());

    //                     let app = AppIcon {
    //                         name: file_name,
    //                         icon: "file://".to_string() + &file_icon,
    //                         path: entry.path().to_string_lossy().to_string(),
    //                     };

    //                     icons.push(app);
    //                 }
    //             }
    //     }

    //     QString::from(serde_json::to_string(&icons).unwrap())
    // }

    // pub fn fetch_pinned_json(&self) -> QString {
    //     let mut pinned_json;
    //     if let Some(config_dir) = BaseDirs::new().map(|dir| dir.config_dir().to_path_buf()) {
    //         let startmenu_dir = config_dir.join("AzuraDE/StartMenu");
    //         let pinned_dir = Path::new(&startmenu_dir);     


    //         pinned_json = fs::read_to_string(pinned_dir.join("pinned.json"));
    //     }

    //     QString::from(&pinned_json.unwrap())
        
    // }

    pub fn refresh_volume(mut self: Pin<&mut Self>) -> QString {
		let current_volume = match AudioDevice::from_default() {
			Ok(device) => {
				println!("{device}");  // e.g. "Built-in Audio (alsa_output.pci-…)"
				match device.get_vol() {
					Ok(volume) => {
						println!("Current volume: {volume}%",);
						QString::from(&volume.to_string())
					}
					Err(error) => {
						eprintln!("Failed to get volume :( -> {error}");
						QString::from("-1") // internally, it inteprets this as no audio
					}
				}
			}
			Err(error) => {
				eprintln!("Failed to get audio device... :( -> {error}");
				QString::from("-1") // internally, it'll inteprets this as no audio                
			}
		};   
        self.as_mut().set_current_system_volume(current_volume.clone());     
        current_volume // ik ts code is real funky but im testing smth-
    }

    pub fn fetch_pinned_json(&self) -> QString {
        // let mut icons: Vec<AppIcon> = Vec::new();
        let Some(config_dir) = BaseDirs::new().map(|dir| dir.config_dir().to_path_buf()) else {
            return QString::default();
        };

        let pinned_path = config_dir.join("AzuraDE/StartMenu/pinned.json");
        let pinned_json = fs::read_to_string(pinned_path).unwrap_or_default();

        QString::from(pinned_json.as_str())
    }

    pub fn fetch_all_apps_json(&self) -> QString {
        // let qt_thread = self.qt_thread();

        // std::thread::spawn(move || {
            let mut icons: Vec<AppIcon> = Vec::new();
            let applications_dir = Path::new("/usr/share/applications");

                    for entry in fs::read_dir(applications_dir).unwrap() {
                        let entry = entry.unwrap();
                        if entry.path().extension().is_some_and(|ext|ext == "desktop") {
                            let file = DesktopEntry::from_path(entry.path(), None::<&[&str]>).unwrap();

                            let file_name = file.name(&["en"]).unwrap_or_default().to_string();
                            let file_icon = freedesktop_icons::lookup(file.icon().unwrap_or_default().to_string().as_str())
                                .with_size(64)
                                .find()
                                .map(|path|path.to_string_lossy().into_owned())
                                .unwrap_or_else(|| "qrc:/assets/icons/exclamation.svg".to_string());

                            let app = AppIcon {
                                name: file_name,
                                icon: "file://".to_string() + &file_icon, // breaks the qrc thingy but will fix soon
                                path: entry.path().to_string_lossy().to_string(),
                            };

                            icons.push(app);
                        }
                    }
            QString::from(serde_json::to_string(&icons).unwrap())
        // });
    }

    pub fn fetch_recents_json(&self) -> QString {
        // i genuinely need to rethink how to implement recents...
        // let Some(config_dir) = BaseDirs::new().map(|dir| dir.config_dir().to_path_buf()) else {
        //     return QString::default();
        // };

        // let recents_path = config_dir.join("AzuraDE/StartMenu/recents.json");
        // let recents_json = fs::read_to_string(recents_path).unwrap_or_default();

        // QString::from(recents_json.as_str())

        let mut icons: Vec<AppIcon> = Vec::new();
        QString::from(serde_json::to_string(&icons).unwrap())
    }

    pub fn fetch_pinned_dock(&self) -> QString {
        let Some(config_dir) = BaseDirs::new().map(|dir| dir.config_dir().to_path_buf()) else {
            return QString::default();
        };

        let pinned_path = config_dir.join("AzuraDE/Dock/pinned.json");
        let pinned_json = fs::read_to_string(pinned_path).unwrap_or_default();

        QString::from(pinned_json.as_str())
    }

    pub fn write_pinned(&self, json_str: &QString) {
        if let Some(config_dir) = BaseDirs::new().map(|dir| dir.config_dir().to_path_buf()) {
            let pinned_path = config_dir.join("AzuraDE/StartMenu");
            let pinned_dir = Path::new(&pinned_path);
            
            fs::write(pinned_dir.join("pinned.json"), json_str.to_string());
        }
    }

    pub fn launch_entry(&self, file: &QString, json_str: &QString) {
        // if let Some(config_dir) = BaseDirs::new().map(|dir| dir.config_dir().to_path_buf()) {
        //     let recents_path = config_dir.join("AzuraDE/StartMenu");
        //     let recents_dir = Path::new(&pinned_path);
            
        //     fs::write(recents_dir.join("recents.json"), json_str.to_string());
        // }        

        std::process::Command::new("dex")
            .arg(file.to_string())
            .spawn()
            .unwrap();
    }    

    pub fn launch_entry_norecents(&self, file: &QString) {
        std::process::Command::new("dex")
            .arg(file.to_string())
            .spawn()
            .unwrap();
    }    
}


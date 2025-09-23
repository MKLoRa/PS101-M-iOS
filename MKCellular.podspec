#
# Be sure to run `pod lib lint MKCellular.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see https://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'MKCellular'
  s.version          = '0.0.1'
  s.summary          = 'A short description of MKCellular.'

# This description is used to generate tags and improve search results.
#   * Think: What does it do? Why did you write it? What is the focus?
#   * Try to keep it short, snappy and to the point.
#   * Write the description between the DESC delimiters below.
#   * Finally, don't worry about the indent, CocoaPods strips it!

  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC

  s.homepage         = 'https://github.com/lovexiaoxia/MKCellular'
  # s.screenshots     = 'www.example.com/screenshots_1', 'www.example.com/screenshots_2'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'lovexiaoxia' => 'aadyx2007@163.com' }
  s.source           = { :git => 'https://github.com/lovexiaoxia/MKCellular.git', :tag => s.version.to_s }
  # s.social_media_url = 'https://twitter.com/<TWITTER_USERNAME>'

  s.ios.deployment_target = '14.0'
  
  s.resource_bundles = {
    'MKCellular' => ['MKCellular/Assets/*.png']
  }
  
  s.subspec 'CTMediator' do |ss|
    ss.source_files = 'MKCellular/Classes/CTMediator/**'
    
    ss.dependency 'MKBaseModuleLibrary'
    
    ss.dependency 'CTMediator'
  end
  
  s.subspec 'DatabaseManager' do |ss|
    
    ss.subspec 'SyncDatabase' do |sss|
      sss.source_files = 'MKCellular/Classes/DatabaseManager/SyncDatabase/**'
    end
    
    ss.subspec 'LogDatabase' do |sss|
      sss.source_files = 'MKCellular/Classes/DatabaseManager/LogDatabase/**'
    end
    
    ss.dependency 'MKBaseModuleLibrary'
    
    ss.dependency 'FMDB'
  end
  
  s.subspec 'SDK' do |ss|
    ss.source_files = 'MKCellular/Classes/SDK/**'
    
    ss.dependency 'MKBaseBleModule'
  end
  
  s.subspec 'Target' do |ss|
    ss.source_files = 'MKCellular/Classes/Target/**'
    
    ss.dependency 'MKCellular/Functions'
  end
  
  s.subspec 'ConnectModule' do |ss|
    ss.source_files = 'MKCellular/Classes/ConnectModule/**'
    
    ss.dependency 'MKCellular/SDK'
    
    ss.dependency 'MKBaseModuleLibrary'
  end
  
  s.subspec 'Expand' do |ss|
    
    ss.subspec 'ExcelManager' do |sss|
      sss.source_files = 'MKCellular/Classes/Expand/ExcelManager/**'
    end
    
    ss.subspec 'FilterCell' do |sss|
      sss.subspec 'FilterBeaconCell' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Expand/FilterCell/FilterBeaconCell/**'
      end
      
      sss.subspec 'FilterByRawDataCell' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Expand/FilterCell/FilterByRawDataCell/**'
      end
      
      sss.subspec 'FilterEditSectionHeaderView' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Expand/FilterCell/FilterEditSectionHeaderView/**'
      end
      
      sss.subspec 'FilterNormalTextFieldCell' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Expand/FilterCell/FilterNormalTextFieldCell/**'
      end
      
      ss.subspec 'ImportServerPage' do |sss|
        sss.subspec 'Controller' do |ssss|
          ssss.source_files = 'MKCellular/Classes/Expand/ImportServerPage/Controller/**'
        end
      end
      
      ss.subspec 'MsgInfoCell' do |sss|
        sss.source_files = 'MKCellular/Classes/Expand/MsgInfoCell/**'
      end
      
      ss.subspec 'TextButtonCell' do |sss|
        sss.source_files = 'MKCellular/Classes/Expand/TextButtonCell/**'
      end
      
    end
    
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
  end
  
  s.subspec 'LoginManager' do |ss|
    ss.source_files = 'MKCellular/Classes/LoginManager/**'
  
    ss.dependency 'MKIotCloudManager'
  end
  
  s.subspec 'Functions' do |ss|
    
    ss.subspec 'AboutPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/AboutPage/Controller/**'
      end
    end
    
    ss.subspec 'AlarmFunctionPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/AlarmFunctionPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/AlarmFunctionPage/Model'
        ssss.dependency 'MKCellular/Functions/AlarmFunctionPage/View'
        
        ssss.dependency 'MKCellular/Functions/AlertAlarmSettingsPage/Controller'
        ssss.dependency 'MKCellular/Functions/SosAlarmSettingsPage/Controller'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/AlarmFunctionPage/Model/**'
      end
      
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/AlarmFunctionPage/View/**'
      end
    end
    
    ss.subspec 'AlertAlarmSettingsPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/AlertAlarmSettingsPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/AlarmFunctionPage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/AlertAlarmSettingsPage/Model/**'
      end
    end
    
    ss.subspec 'AuxiliaryPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/AuxiliaryPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/DownlinkPage/Controller'
        ssss.dependency 'MKCellular/Functions/ManDownPage/Controller'
        ssss.dependency 'MKCellular/Functions/AlarmFunctionPage/Controller'
        ssss.dependency 'MKCellular/Functions/AxisDataReport/Controller'
        
      end
    end
    
    ss.subspec 'AxisDataReport' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/AxisDataReport/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/AxisDataReport/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/AxisDataReport/Model/**'
      end
    end
    
    ss.subspec 'AxisSettingPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/AxisSettingPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/AxisSettingPage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/AxisSettingPage/Model/**'
      end
    end
    
    ss.subspec 'BleFixPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/BleFixPage/Controller/**'
      
        ssss.dependency 'MKCellular/Functions/BleFixPage/Model'
        ssss.dependency 'MKCellular/Functions/BleFixPage/View'
      
        ssss.dependency 'MKCellular/Functions/FilterPages'
      end
    
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/BleFixPage/Model/**'
      end
    
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/BleFixPage/View/**'
      end
    end
    
    ss.subspec 'BleSettingsPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/BleSettingsPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/BleSettingsPage/Model'
        ssss.dependency 'MKCellular/Functions/BleSettingsPage/View'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/BleSettingsPage/Model/**'
      end
      
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/BleSettingsPage/View/**'
      end
      
    end
    
    ss.subspec 'DebuggerPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/DebuggerPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/DebuggerPage/View'
      end
      
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/DebuggerPage/View/**'
      end
      
    end
    
    ss.subspec 'DeviceInfoPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/DeviceInfoPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/DeviceInfoPage/Model'
        
        ssss.dependency 'MKCellular/Functions/UpdatePage/Controller'
        ssss.dependency 'MKCellular/Functions/SelftestPage/Controller'
        ssss.dependency 'MKCellular/Functions/DebuggerPage/Controller'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/DeviceInfoPage/Model/**'
      end
      
    end
    
    ss.subspec 'DeviceModePage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/DeviceModePage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/StandbyModePage/Controller'
        ssss.dependency 'MKCellular/Functions/TimingModePage/Controller'
        ssss.dependency 'MKCellular/Functions/PeriodicModePage/Controller'
        ssss.dependency 'MKCellular/Functions/MotionModePage/Controller'
      end
    end
    
    ss.subspec 'DeviceSettingPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/DeviceSettingPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/DeviceSettingPage/Model'
        
        ssss.dependency 'MKCellular/Functions/SynDataPage/Controller'
        ssss.dependency 'MKCellular/Functions/OnOffSettingsPage/Controller'
        ssss.dependency 'MKCellular/Functions/IndicatorSettingsPage/Controller'
        ssss.dependency 'MKCellular/Functions/NtpSettingPage/Controller'
        ssss.dependency 'MKCellular/Functions/DeviceInfoPage/Controller'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/DeviceSettingPage/Model/**'
      end
      
    end
    
    ss.subspec 'DownlinkPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/DownlinkPage/Controller/**'
      end
    end
    
    ss.subspec 'FilterPages' do |sss|
      
      sss.subspec 'FilterByAdvNamePage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByAdvNamePage/Controller/**'
        
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByAdvNamePage/Model'
          
        end
      
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByAdvNamePage/Model/**'
        end
      end
      
      sss.subspec 'FilterByBeaconPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByBeaconPage/Controller/**'
        
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByBeaconPage/Header'
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByBeaconPage/Model'
          
        end
        
        ssss.subspec 'Header' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByBeaconPage/Header/**'
        end
      
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByBeaconPage/Model/**'
          
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByBeaconPage/Header'
        end
      end
      
      sss.subspec 'FilterByBXPButtonPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByBXPButtonPage/Controller/**'
        
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByBXPButtonPage/Model'
          
        end
      
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByBXPButtonPage/Model/**'
        end
      end
      
      sss.subspec 'FilterByBXPTagPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByBXPTagPage/Controller/**'
        
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByBXPTagPage/Model'
          
        end
      
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByBXPTagPage/Model/**'
        end
      end
      
      sss.subspec 'FilterByMacPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByMacPage/Controller/**'
        
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByMacPage/Model'
          
        end
      
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByMacPage/Model/**'
        end
      end
      
      sss.subspec 'FilterByOtherPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByOtherPage/Controller/**'
        
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByOtherPage/Model'
          
        end
      
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByOtherPage/Model/**'
        end
      end
      
      sss.subspec 'FilterByPirPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByPirPage/Controller/**'
        
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByPirPage/Model'
          
        end
      
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByPirPage/Model/**'
        end
      end
      
      sss.subspec 'FilterByRawDataPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByRawDataPage/Controller/**'
        
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByRawDataPage/Model'
          
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByBeaconPage/Controller'
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByUIDPage/Controller'
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByURLPage/Controller'
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByTLMPage/Controller'
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByBXPButtonPage/Controller'
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByBXPTagPage/Controller'
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByPirPage/Controller'
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByOtherPage/Controller'
          
        end
      
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByRawDataPage/Model/**'
        end
      end
      
      sss.subspec 'FilterByTLMPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByTLMPage/Controller/**'
        
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByTLMPage/Model'
          
        end
      
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByTLMPage/Model/**'
        end
      end
      
      sss.subspec 'FilterByUIDPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByUIDPage/Controller/**'
        
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByUIDPage/Model'
          
        end
      
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByUIDPage/Model/**'
        end
      end
      
      sss.subspec 'FilterByURLPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByURLPage/Controller/**'
        
          sssss.dependency 'MKCellular/Functions/FilterPages/FilterByURLPage/Model'
          
        end
      
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKCellular/Classes/Functions/FilterPages/FilterByURLPage/Model/**'
        end
      end
      
    end
    
    ss.subspec 'GeneralPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/GeneralPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/GeneralPage/Model'
        
        ssss.dependency 'MKCellular/Functions/DeviceModePage/Controller'
        ssss.dependency 'MKCellular/Functions/AuxiliaryPage/Controller'
        ssss.dependency 'MKCellular/Functions/BleSettingsPage/Controller'
        ssss.dependency 'MKCellular/Functions/AxisSettingPage/Controller'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/GeneralPage/Model/**'
      end
      
    end
    
    ss.subspec 'IndicatorSettingsPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/IndicatorSettingsPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/IndicatorSettingsPage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/IndicatorSettingsPage/Model/**'
      end
      
    end
    
    ss.subspec 'LCGpsFixPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/LCGpsFixPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/LCGpsFixPage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/LCGpsFixPage/Model/**'
      end
      
    end
    
    ss.subspec 'ManDownPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/ManDownPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/ManDownPage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/ManDownPage/Model/**'
      end
      
    end
    
    ss.subspec 'MotionModePage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/MotionModePage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/MotionModePage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/MotionModePage/Model/**'
      end
      
    end
    
    ss.subspec 'NetworkPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/NetworkPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/NetworkPage/Model'
        
        ssss.dependency 'MKCellular/Functions/NetworkSettingsPage/Controller'
        ssss.dependency 'MKCellular/Functions/SyncDevicePage/Controller'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/NetworkPage/Model/**'
      end
      
    end
    
    ss.subspec 'NtpSettingPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/NtpSettingPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/NtpSettingPage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/NtpSettingPage/Model/**'
      end
      
    end
    
    ss.subspec 'NetworkSettingsPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/NetworkSettingsPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/NetworkSettingsPage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/NetworkSettingsPage/Model/**'
      end
      
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/NetworkSettingsPage/View/**'
      end
      
    end
    
    ss.subspec 'OnOffSettingsPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/OnOffSettingsPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/OnOffSettingsPage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/OnOffSettingsPage/Model/**'
      end
      
    end
    
    ss.subspec 'PeriodicModePage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/PeriodicModePage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/PeriodicModePage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/PeriodicModePage/Model/**'
      end
      
    end
    
    ss.subspec 'PositionPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/PositionPage/Controller/**'
                        
        ssss.dependency 'MKCellular/Functions/WifiFixPage/Controller'
        ssss.dependency 'MKCellular/Functions/BleFixPage/Controller'
        ssss.dependency 'MKCellular/Functions/LCGpsFixPage/Controller'
      end
    end
    
    ss.subspec 'ScanPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/ScanPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/ScanPage/Model'
        ssss.dependency 'MKCellular/Functions/ScanPage/View'
        
        ssss.dependency 'MKCellular/Functions/TabBarPage/Controller'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/ScanPage/Model/**'
      end
      
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/ScanPage/View/**'
        ssss.dependency 'MKCellular/Functions/ScanPage/Model'
      end
    end
    
    ss.subspec 'SelftestPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/SelftestPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/SelftestPage/View'
        ssss.dependency 'MKCellular/Functions/SelftestPage/Model'
      end
      
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/SelftestPage/View/**'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/SelftestPage/Model/**'
      end
    end
    
    ss.subspec 'SosAlarmSettingsPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/SosAlarmSettingsPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/SosAlarmSettingsPage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/SosAlarmSettingsPage/Model/**'
      end
    end
    
    ss.subspec 'StandbyModePage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/StandbyModePage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/StandbyModePage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/StandbyModePage/Model/**'
      end
    end
    
    ss.subspec 'SyncDevicePage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/SyncDevicePage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/SyncDevicePage/Model'
        ssss.dependency 'MKCellular/Functions/SyncDevicePage/View'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/SyncDevicePage/Model/**'
      end
      
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/SyncDevicePage/View/**'
      end
    end
    
    ss.subspec 'SynDataPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/SynDataPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/SynDataPage/View'
      end
      
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/SynDataPage/View/**'
      end
    end
    
    ss.subspec 'TabBarPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/TabBarPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/NetworkPage/Controller'
        ssss.dependency 'MKCellular/Functions/PositionPage/Controller'
        ssss.dependency 'MKCellular/Functions/GeneralPage/Controller'
        ssss.dependency 'MKCellular/Functions/DeviceSettingPage/Controller'
      end
    end
    
    ss.subspec 'TimingModePage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/TimingModePage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/TimingModePage/Model'
        ssss.dependency 'MKCellular/Functions/TimingModePage/View'
        
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/TimingModePage/Model/**'
      end
      
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/TimingModePage/View/**'
      end
    end
    
    ss.subspec 'UpdatePage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/UpdatePage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/UpdatePage/Model'
        
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/UpdatePage/Model/**'
      end
    end
    
    ss.subspec 'WifiFixPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/WifiFixPage/Controller/**'
        
        ssss.dependency 'MKCellular/Functions/WifiFixPage/Model'
        
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKCellular/Classes/Functions/WifiFixPage/Model/**'
      end
    end
    
    ss.dependency 'MKCellular/SDK'
    ss.dependency 'MKCellular/DatabaseManager'
    ss.dependency 'MKCellular/CTMediator'
    ss.dependency 'MKCellular/ConnectModule'
    ss.dependency 'MKCellular/Expand'
    ss.dependency 'MKCellular/LoginManager'
    
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
    ss.dependency 'HHTransition'
    ss.dependency 'MLInputDodger'
    ss.dependency 'iOSDFULibrary',  '4.13.0'
    
  end
end

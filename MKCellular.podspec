Pod::Spec.new do |s|
  s.name             = 'MKCellular'
  s.version          = '0.0.1'
  s.summary          = 'A short description of MKCellular.'
  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC
  s.homepage         = 'https://github.com/lovexiaoxia/MKCellular'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'lovexiaoxia' => 'aadyx2007@163.com' }
  s.source           = { :git => 'https://github.com/lovexiaoxia/MKCellular.git', :tag => s.version.to_s }
  s.ios.deployment_target = '18.0'
  
  s.resource_bundles = {
    'MKCellular' => ['MKCellular/Assets/*.png']
  }
  
  s.subspec 'CTMediator' do |ss|
    ss.source_files = 'MKCellular/Classes/CTMediator/**/*.{h,m}'
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'CTMediator'
  end
  
  s.subspec 'DatabaseManager' do |ss|
    ss.source_files = 'MKCellular/Classes/DatabaseManager/**/*.{h,m}'
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'FMDB'
  end
  
  s.subspec 'SDK' do |ss|
    ss.source_files = 'MKCellular/Classes/SDK/**/*.{h,m}'
    ss.dependency 'MKBaseBleModule'
  end
  
  s.subspec 'Target' do |ss|
    ss.source_files = 'MKCellular/Classes/Target/**/*.{h,m}'
    ss.dependency 'MKCellular/Functions'
  end
  
  s.subspec 'ConnectModule' do |ss|
    ss.source_files = 'MKCellular/Classes/ConnectModule/**/*.{h,m}'
    ss.dependency 'MKCellular/SDK'
    ss.dependency 'MKBaseModuleLibrary'
  end
  
  s.subspec 'Expand' do |ss|
    ss.source_files = 'MKCellular/Classes/Expand/**/*.{h,m}'
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
  end
  
  s.subspec 'LoginManager' do |ss|
    ss.source_files = 'MKCellular/Classes/LoginManager/**/*.{h,m}'
    ss.dependency 'MKIotCloudManager'
  end
  
  s.subspec 'Functions' do |ss|
    ss.source_files = 'MKCellular/Classes/Functions/**/*.{h,m}'
    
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
    ss.dependency 'iOSDFULibrary', '4.13.0'
  end
  
  # 注意：不写 default_subspecs，让调用者自己选择
end

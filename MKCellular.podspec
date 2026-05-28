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
  s.ios.deployment_target = '14.0'
  
  s.static_framework = true
  
  s.pod_target_xcconfig = {
    'OTHER_LDFLAGS' => '-ObjC',
    'CLANG_ALLOW_NON_MODULAR_INCLUDES_IN_FRAMEWORK_MODULES' => 'YES'
  }
  
  # ========== 资源文件 ==========
  s.resource_bundles = {
    'MKCellular' => ['MKCellular/Assets/*.png']
  }
  
  # ========== SDK 层（独立给客户使用，只依赖蓝牙库）==========
  s.subspec 'SDK' do |ss|
    ss.source_files = 'MKCellular/Classes/SDK/**/*.{h,m}'
    ss.dependency 'MKBaseBleModule'
  end
  
  # ========== 数据库层 ==========
  s.subspec 'DatabaseManager' do |ss|
    ss.source_files = 'MKCellular/Classes/DatabaseManager/**/*.{h,m}'
    ss.dependency 'FMDB'
    ss.dependency 'MKBaseModuleLibrary'
  end
  
  # ========== CTMediator 路由层 ==========
  s.subspec 'CTMediator' do |ss|
    ss.source_files = 'MKCellular/Classes/CTMediator/**/*.{h,m}'
    ss.dependency 'CTMediator'
    ss.dependency 'MKBaseModuleLibrary'
  end
  
  # ========== 扩展工具层 ==========
  s.subspec 'Expand' do |ss|
    ss.source_files = 'MKCellular/Classes/Expand/**/*.{h,m}'
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
  end
  
  # ========== 连接模块 ==========
  s.subspec 'ConnectModule' do |ss|
    ss.source_files = 'MKCellular/Classes/ConnectModule/**/*.{h,m}'
    ss.dependency 'MKCellular/SDK'
    ss.dependency 'MKBaseModuleLibrary'
  end
  
  # ========== 登录管理 ==========
  s.subspec 'LoginManager' do |ss|
    ss.source_files = 'MKCellular/Classes/LoginManager/**/*.{h,m}'
    ss.dependency 'MKIotCloudManager'
    ss.dependency 'MKBaseModuleLibrary'
  end
  
  # ========== Target 层（CTMediator 入口）==========
  s.subspec 'Target' do |ss|
    ss.source_files = 'MKCellular/Classes/Target/**/*.{h,m}'
    ss.dependency 'MKCellular/Functions'
  end
  
  # ========== 完整功能层（包含所有页面，默认安装）==========
  s.subspec 'Functions' do |ss|
    ss.source_files = 'MKCellular/Classes/Functions/**/*.{h,m}'
    
    # 模块内依赖
    ss.dependency 'MKCellular/SDK'
    ss.dependency 'MKCellular/DatabaseManager'
    ss.dependency 'MKCellular/CTMediator'
    ss.dependency 'MKCellular/ConnectModule'
    ss.dependency 'MKCellular/Expand'
    ss.dependency 'MKCellular/LoginManager'
    
    # 公共依赖
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
    ss.dependency 'HHTransition'
    ss.dependency 'MLInputDodger'
    ss.dependency 'iOSDFULibrary', '4.13.0'
  end
  
  # ========== 默认安装 Functions ==========
  s.default_subspecs = ['Functions']
end

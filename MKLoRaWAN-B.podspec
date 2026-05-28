Pod::Spec.new do |s|
  s.name             = 'MKLoRaWAN-B'
  s.version          = '1.1.2'
  s.summary          = 'MOKO LW003.'
  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC
  s.homepage         = 'https://github.com/MKLoRa/MKLW003Module-iOS'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'aadyx2007@163.com' => 'aadyx2007@163.com' }
  s.source           = { :git => 'https://github.com/MKLoRa/MKLW003Module-iOS.git', :tag => s.version.to_s }
  s.ios.deployment_target = '14.0'
  
  # ========== 资源文件 ==========
  s.resource_bundles = {
    'MKLoRaWAN-B' => ['MKLoRaWAN-B/Assets/*.png']
  }
  
  # ========== CTMediator 路由层 ==========
  s.subspec 'CTMediator' do |ss|
    ss.source_files = 'MKLoRaWAN-B/Classes/CTMediator/**/*.{h,m}'
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'CTMediator'
  end
  
  # ========== 数据库层 ==========
  s.subspec 'DatabaseManager' do |ss|
    ss.source_files = 'MKLoRaWAN-B/Classes/DatabaseManager/**/*.{h,m}'
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'FMDB'
  end
  
  # ========== SDK 层 ==========
  s.subspec 'SDK' do |ss|
    ss.source_files = 'MKLoRaWAN-B/Classes/SDK/**/*.{h,m}'
    ss.dependency 'MKBaseBleModule'
  end
  
  # ========== Target 层 ==========
  s.subspec 'Target' do |ss|
    ss.source_files = 'MKLoRaWAN-B/Classes/Target/**/*.{h,m}'
    ss.dependency 'MKLoRaWAN-B/Functions'
  end
  
  # ========== 连接模块 ==========
  s.subspec 'ConnectModule' do |ss|
    ss.source_files = 'MKLoRaWAN-B/Classes/ConnectModule/**/*.{h,m}'
    ss.dependency 'MKLoRaWAN-B/SDK'
    ss.dependency 'MKBaseModuleLibrary'
  end
  
  # ========== 完整功能层（包含所有页面）==========
  s.subspec 'Functions' do |ss|
    ss.source_files = 'MKLoRaWAN-B/Classes/Functions/**/*.{h,m}'
    
    # 模块内依赖
    ss.dependency 'MKLoRaWAN-B/SDK'
    ss.dependency 'MKLoRaWAN-B/DatabaseManager'
    ss.dependency 'MKLoRaWAN-B/CTMediator'
    ss.dependency 'MKLoRaWAN-B/ConnectModule'
    
    # 公共依赖
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
    ss.dependency 'HHTransition'
    ss.dependency 'MLInputDodger'
    ss.dependency 'iOSDFULibrary', '4.13.0'
  end
  
end

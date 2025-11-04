export enum AppStorageMap {
  USER_INFO = 'userInfo',
  TOKEN = 'token',
}

export enum RouterMap {
  // 闪屏页
  SPLASH_PAGE = 'SplashPage',
  // 隐私协议页
  PRIVACY_POLICY_PAGE = 'PrivacyPage',
  // 主入口页
  MAIN_ENTRY = 'MainEntry',
  // 首页
  HOME_PAGE = 'HomePage',
  // 详情页
  DETAIL_PAGE = 'DetailPage',
  // 主页面
  MAIN_PAGE = 'MainPage',
  // 索引页
  INDEX_PAGE = 'Index',
}

export class CommonConstants {
  // 隐私协议同意标志
  public static readonly PRIVACY_POLICY_KEY: string = 'privacy_policy_agreed';
}
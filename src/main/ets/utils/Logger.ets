import { hilog } from '@kit.PerformanceAnalysisKit';

export class Logger {
  private static domain: number = 0xff00;
  private static prefix: string = 'HarmonyOSApp';

  /**
   * 输出调试日志
   * @param tag 日志标签
   * @param message 日志消息
   */
  public static debug(tag: string, message: string): void {
    hilog.debug(Logger.domain, tag, '%{public}s', message);
  }

  /**
   * 输出信息日志
   * @param tag 日志标签
   * @param message 日志消息
   */
  public static info(tag: string, message: string): void {
    hilog.info(Logger.domain, tag, '%{public}s', message);
  }

  /**
   * 输出警告日志
   * @param tag 日志标签
   * @param message 日志消息
   */
  public static warn(tag: string, message: string): void {
    hilog.warn(Logger.domain, tag, '%{public}s', message);
  }

  /**
   * 输出错误日志
   * @param tag 日志标签
   * @param message 日志消息
   */
  public static error(tag: string, message: string): void {
    hilog.error(Logger.domain, tag, '%{public}s', message);
  }
}

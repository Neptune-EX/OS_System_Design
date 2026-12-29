// /*
//  * Copyright (c) 2025 Huawei Device Co., Ltd.
//  * Licensed under the Apache License,Version 2.0 (the "License");
//  * you may not use this file except in compliance with the License.
//  * You may obtain a copy of the License at
//  *
//  * http://www.apache.org/licenses/LICENSE-2.0
//  *
//  * Unless required by applicable law or agreed to in writing, software
//  * distributed under the License is distributed on an "AS IS" BASIS,
//  * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
//  * See the License for the specific language governing permissions and
//  * limitations under the License.
//  */
//
// import { fileIo } from '@kit.CoreFileKit';
// import { common } from '@kit.AbilityKit';
// import { buffer } from '@kit.ArkTS';
// import { hilog } from '@kit.PerformanceAnalysisKit';
//
// const uiContext: UIContext | undefined = AppStorage.get('uiContext');
//
// // Obtaining the Application File Path
// let context = uiContext!.getHostContext() as common.UIAbilityContext;
// let filesDir = context.filesDir;
// let res: string = '';
//
// /**
//  * readFile.
//  * Reads the contents of a file and returns a string.
//  * @return string.
//  */
// export function readFile(filename: string): string {
//   try {
//     let filePath = filesDir + '/' + filename;
//     console.log(`文件路径:${filePath}`);
//
//     let stat = fileIo.statSync(filePath);
//     let size = stat.size;
//     let buf = new ArrayBuffer(size);
//     // Open a file stream based on the file path.
//     let fileStream = fileIo.createStreamSync(filePath, "r+");
//     // File stream reading information
//     fileStream.readSync(buf);
//     // Converts the read information to the string type and returns the string type.
//     let con = buffer.from(buf, 0);
//     res = con.toString();
//     fileStream.close();
//     return res;
//   } catch (error) {
//     hilog.error(0x0000, 'readFile', `readFile catch error, code: ${error.code}, message: ${error.message}`);
//     return '';
//   }
// }
/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License,Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { fileIo } from '@kit.CoreFileKit';
import { common } from '@kit.AbilityKit';
import { buffer } from '@kit.ArkTS';
import { hilog } from '@kit.PerformanceAnalysisKit';

const uiContext: UIContext | undefined = AppStorage.get('uiContext');

// Obtaining the Application File Path
let context = uiContext!.getHostContext() as common.UIAbilityContext;
let filesDir = context.filesDir;

/**
 * readFile.
 * Reads the contents of a file and returns a string.
 * @return Promise<string>.
 */
export async function readFile(filename: string): Promise<string> {
  try {
    const filePath: string = filesDir + '/' + filename;
    console.log(`文件路径:${filePath}`);

    const stat: fileIo.Stat = await fileIo.stat(filePath);
    const size: number = stat.size;
    console.log(`文件大小: ${size} 字节`);

    // 如果文件为空，直接返回空字符串
    if (size === 0) {
      console.log('文件为空');
      return '';
    }

    const buf: ArrayBuffer = new ArrayBuffer(size);
    const fileStream: fileIo.Stream = await fileIo.createStream(filePath, "r");
    try {
      const bytesRead: number = await fileStream.read(buf);
      return buffer.from(buf, 0, bytesRead).toString();
    } finally {
      await fileStream.close();
    }
  } catch (error) {
    hilog.error(0x0000, 'readFile', `readFile catch error, code: ${error.code}, message: ${error.message}`);
    return '';
  }
}
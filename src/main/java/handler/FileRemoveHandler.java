package handler;
//FileRemoverHandler.java
import java.io.File;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class FileRemoveHandler {
	
	private static final Logger log = LoggerFactory.getLogger(FileRemoveHandler.class);

	public boolean deleteFile(String savePath, String fileName) {
		boolean isDel = false;
		
		// 파일 객체 생성 / 썸네일 객체 생성
		File fileDir = new File(savePath);
		File removeFile = new File(fileDir+File.separator+fileName);
		File removeThumbFile = new File(fileDir+File.separator+"th_"+fileName);
		
		// 파일 존재 여부 확인
		if(removeFile.exists()) {
			isDel = removeFile.delete();
			log.info(">> removeFile >>{}", isDel);
			if(removeThumbFile.exists()) {
				isDel = removeThumbFile.delete();
				log.info(">> removeThumbFile >>{}", isDel);
			}
		}
		
		return isDel;
	}

}
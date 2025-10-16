package coffeandcommit.crema.global.storage.impl;

import coffeandcommit.crema.global.storage.StorageService;
import coffeandcommit.crema.global.storage.dto.FileUploadResponse;
import coffeandcommit.crema.global.validation.ValidatedFile;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.annotation.Profile;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;

/**
 * 로컬 개발 전용 스토리지 서비스
 * 실제 파일을 local-storage 폴더에 저장하고 로컬 URL을 반환합니다.
 */
@Slf4j
@Service
@Profile("local")
public class LocalStorageServiceImpl implements StorageService {

    private static final String STORAGE_DIR = "local-storage";
    private static final String BASE_URL = "http://localhost:8080/files";

    public LocalStorageServiceImpl() {
        // 로컬 스토리지 디렉토리 생성
        try {
            Path storagePath = Paths.get(STORAGE_DIR);
            if (!Files.exists(storagePath)) {
                Files.createDirectories(storagePath);
            }
            log.info("Local storage initialized at: {}", storagePath.toAbsolutePath());
        } catch (IOException e) {
            log.error("Failed to create local storage directory", e);
        }
    }

    private String getFileKey(String folder, String userId, String fileName) {
        String fileNameWithUserId = userId + "_" + System.currentTimeMillis() + "_" + fileName;
        return folder + "/" + fileNameWithUserId;
    }

    @Override
    public FileUploadResponse uploadFile(ValidatedFile file, String folder, String userId) {
        try {
            String fileKey = getFileKey(folder, userId, file.getOriginalFilename());
            Path filePath = Paths.get(STORAGE_DIR, fileKey);

            // 폴더 생성
            Files.createDirectories(filePath.getParent());

            // 파일 저장
            Files.copy(file.getFile().getInputStream(), filePath, StandardCopyOption.REPLACE_EXISTING);

            String fileUrl = BASE_URL + "/" + fileKey;

            log.info("File uploaded to local storage: {}", filePath.toAbsolutePath());

            return FileUploadResponse.builder()
                    .fileKey(fileKey)
                    .fileUrl(fileUrl)
                    .build();
        } catch (IOException e) {
            log.error("Failed to upload file to local storage", e);
            throw new RuntimeException("파일 업로드 실패", e);
        }
    }

    @Override
    public String generateViewUrl(String fileKey) {
        // 로컬에서는 바로 접근 가능한 URL 반환
        return BASE_URL + "/" + fileKey;
    }

    @Override
    public void deleteFile(String fileKey) {
        try {
            Path filePath = Paths.get(STORAGE_DIR, fileKey);
            Files.deleteIfExists(filePath);
            log.info("File deleted from local storage: {}", filePath.toAbsolutePath());
        } catch (IOException e) {
            log.error("Failed to delete file from local storage", e);
            throw new RuntimeException("파일 삭제 실패", e);
        }
    }
}

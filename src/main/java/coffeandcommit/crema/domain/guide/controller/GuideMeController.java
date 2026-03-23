package coffeandcommit.crema.domain.guide.controller;

import coffeandcommit.crema.domain.guide.dto.request.*;
import coffeandcommit.crema.domain.guide.dto.response.*;
import coffeandcommit.crema.domain.guide.service.GuideMeService;
import coffeandcommit.crema.global.auth.annotation.LoginMemberId;
import coffeandcommit.crema.global.common.exception.BaseException;
import coffeandcommit.crema.global.common.exception.code.ErrorStatus;
import coffeandcommit.crema.global.common.exception.response.ApiResponse;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotEmpty;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Slf4j
@RestController
@RequestMapping("/api/guides/me")
@RequiredArgsConstructor
@Tag(name = "GuideMe" , description = "가이드 본인 API")
public class GuideMeController {

    private final GuideMeService guideMeService;

    @Operation(summary = "가이드 직무 분야 등록", description = "가이드의 직무 분야를 등록합니다.")
    @PostMapping("/job-field")
    public ResponseEntity<ApiResponse<GuideJobFieldResponseDTO>> registerJobField(
            @LoginMemberId String loginMemberId,
            @RequestBody GuideJobFieldRequestDTO guideJobFieldRequestDTO) {

        GuideJobFieldResponseDTO result = guideMeService.registerGuideJobField(loginMemberId, guideJobFieldRequestDTO);
        return ResponseEntity.ok(ApiResponse.onSuccess("직무 분야 등록 완료", result));
    }

    @Operation(summary = "가이드 채팅 주제 등록", description = "가이드의 채팅 주제를 등록합니다.")
    @PostMapping("/chat-topics")
    public ResponseEntity<ApiResponse<List<GuideChatTopicResponseDTO>>> registerChatTopics(
            @LoginMemberId String loginMemberId,
            @Valid @RequestBody GuideChatTopicRequestDTO guideChatTopicRequestDTO) {

        if (guideChatTopicRequestDTO == null
                || guideChatTopicRequestDTO.getTopics() == null
                || guideChatTopicRequestDTO.getTopics().isEmpty()) {
            throw new BaseException(ErrorStatus.INVALID_TOPIC);
        }

        List<GuideChatTopicResponseDTO> result = guideMeService.registerChatTopics(loginMemberId, guideChatTopicRequestDTO);
        return ResponseEntity.ok(ApiResponse.onSuccess("채팅 주제 등록 완료", result));
    }

    @Operation(summary = "가이드 채팅 주제 삭제", description = "가이드의 채팅 주제를 삭제합니다.")
    @DeleteMapping("/chat-topics/{topicId}")
    public ResponseEntity<ApiResponse<List<GuideChatTopicResponseDTO>>> deleteChatTopic(
            @LoginMemberId String loginMemberId,
            @PathVariable("topicId") Long topicId) {

        List<GuideChatTopicResponseDTO> result = guideMeService.deleteChatTopic(loginMemberId, topicId);
        return ResponseEntity.ok(ApiResponse.onSuccess("채팅 주제 삭제 완료", result));
    }

    @Operation(summary = "가이드 해시태그 등록", description = "가이드의 해시태그를 등록합니다. 최대 5개까지 등록할 수 있습니다.")
    @PostMapping("/hashtags")
    public ResponseEntity<ApiResponse<List<GuideHashTagResponseDTO>>> registerGuideHashTags(
            @Valid @NotEmpty @RequestBody List<GuideHashTagRequestDTO> guideHashTagRequestDTOs,
            @LoginMemberId String loginMemberId) {

        List<GuideHashTagResponseDTO> result = guideMeService.registerGuideHashTags(loginMemberId, guideHashTagRequestDTOs);
        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.onSuccess("가이드 해시태그 등록 완료", result));
    }

    @Operation(summary = "가이드 해시태그 삭제", description = "가이드의 해시태그를 삭제합니다.")
    @DeleteMapping("/hashtags/{hashTagId}")
    public ResponseEntity<ApiResponse<List<GuideHashTagResponseDTO>>> deleteGuideHashTag(
            @PathVariable Long hashTagId,
            @LoginMemberId String loginMemberId) {

        List<GuideHashTagResponseDTO> result = guideMeService.deleteGuideHashTag(loginMemberId, hashTagId);
        return ResponseEntity.ok(ApiResponse.onSuccess("가이드 해시태그 삭제 완료", result));
    }

    @Operation(summary = "가이드 스케줄 등록", description = "가이드의 스케줄을 등록합니다.")
    @PostMapping("/schedules")
    public ResponseEntity<ApiResponse<GuideScheduleResponseDTO>> registerGuideSchedules(
            @Valid @RequestBody GuideScheduleRequestDTO guideScheduleRequestDTO,
            @LoginMemberId String loginMemberId) {

        GuideScheduleResponseDTO result = guideMeService.registerGuideSchedules(loginMemberId, guideScheduleRequestDTO);
        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.onSuccess("가이드 스케줄 등록 완료", result));
    }

    @Operation(summary = "가이드 스케줄 삭제", description = "가이드의 스케줄을 삭제합니다.")
    @DeleteMapping("/schedules/{timeSlotId}")
    public ResponseEntity<ApiResponse<GuideScheduleResponseDTO>> deleteGuideSchedule(
            @PathVariable Long timeSlotId,
            @LoginMemberId String loginMemberId) {

        GuideScheduleResponseDTO result = guideMeService.deleteGuideSchedule(loginMemberId, timeSlotId);
        return ResponseEntity.ok(ApiResponse.onSuccess("가이드 스케줄 삭제 완료", result));
    }

    @Operation(summary = "가이드 경험 소주제 등록", description = "가이드의 경험 소주제를 등록합니다.")
    @PostMapping("/experiences/details")
    public ResponseEntity<ApiResponse<GuideExperienceDetailResponseDTO>> registerExperienceDetail(
            @Valid @RequestBody GuideExperienceDetailRequestDTO guideExperienceDetailRequestDTO,
            @LoginMemberId String loginMemberId) {

        GuideExperienceDetailResponseDTO result = guideMeService.registerExperienceDetail(loginMemberId, guideExperienceDetailRequestDTO);
        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.onSuccess("가이드 경험 소주제 등록 완료", result));
    }

    @Operation(summary = "가이드 경험 소주제 삭제", description = "가이드의 경험 소주제를 삭제합니다.")
    @DeleteMapping("/experiences/details/{experienceDetailId}")
    public ResponseEntity<ApiResponse<GuideExperienceDetailResponseDTO>> deleteExperienceDetail(
            @PathVariable Long experienceDetailId,
            @LoginMemberId String loginMemberId) {

        GuideExperienceDetailResponseDTO result = guideMeService.deleteExperienceDetail(loginMemberId, experienceDetailId);
        return ResponseEntity.ok(ApiResponse.onSuccess("가이드 경험 소주제 삭제 완료", result));
    }

    @Operation(summary = "가이드 경험 목록 등록", description = "가이드의 경험 목록을 등록합니다.")
    @PostMapping("/experiences")
    public ResponseEntity<ApiResponse<GuideExperienceResponseDTO>> registerGuideExperience(
            @Valid @RequestBody GuideExperienceRequestDTO guideExperienceRequestDTO,
            @LoginMemberId String loginMemberId) {

        GuideExperienceResponseDTO result = guideMeService.registerGuideExperience(loginMemberId, guideExperienceRequestDTO);
        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.onSuccess("가이드 경험 목록 등록 완료", result));
    }

    @Operation(summary = "가이드 경험 목록 삭제", description = "가이드의 경험 목록을 삭제합니다.")
    @DeleteMapping("/experiences/{experienceId}")
    public ResponseEntity<ApiResponse<GuideExperienceResponseDTO>> deleteGuideExperience(
            @PathVariable Long experienceId,
            @LoginMemberId String loginMemberId) {

        GuideExperienceResponseDTO result = guideMeService.deleteGuideExperience(loginMemberId, experienceId);
        return ResponseEntity.ok(ApiResponse.onSuccess("가이드 경험 목록 삭제 완료", result));
    }

    @Operation(summary = "가이드 커피챗 등록", description = "가이드의 커피챗을 등록합니다.")
    @PostMapping("/coffeechat")
    public ResponseEntity<ApiResponse<GuideCoffeeChatResponseDTO>> registerGuideCoffeeChat(
            @LoginMemberId String loginMemberId,
            @Valid @RequestBody GuideCoffeeChatRequestDTO requestDTO) {

        GuideCoffeeChatResponseDTO result = guideMeService.registerGuideCoffeeChat(loginMemberId, requestDTO);
        return ResponseEntity.ok(ApiResponse.onSuccess("가이드 커피챗 등록 성공", result));
    }

    @Operation(summary = "가이드 대기중 커피챗 조회", description = "가이드 본인의 가이드 대기중 커피챗 목록을 조회합니다.")
    @GetMapping("/reservations/pending")
    public ResponseEntity<ApiResponse<List<GuidePendingReservationResponseDTO>>> getPendingReservations(
            @LoginMemberId String loginMemberId) {

        List<GuidePendingReservationResponseDTO> result = guideMeService.getPendingReservations(loginMemberId);
        return ResponseEntity.ok(ApiResponse.onSuccess("가이드 대기중 커피챗 조회 성공", result));
    }

    @Operation(summary = "가이드 공개 상태 변경", description = "가이드의 공개 상태를 변경합니다.")
    @PatchMapping("/visibility")
    public ResponseEntity<ApiResponse<Void>> updateGuideVisibility(
            @LoginMemberId String loginMemberId,
            @RequestBody GuideVisibilityRequestDTO guideVisibilityRequestDTO) {

        guideMeService.updateGuideVisibility(loginMemberId, guideVisibilityRequestDTO);
        return ResponseEntity.ok(ApiResponse.onSuccess("가이드 공개 상태 변경 완료", null));
    }

    @Operation(summary = "내 리뷰 조회", description = "가이드 본인의 리뷰 목록을 조회합니다.")
    @GetMapping("/reviews")
    public ResponseEntity<ApiResponse<Page<GuideReviewResponseDTO>>> getMyReviews(
            @LoginMemberId String loginMemberId,
            Pageable pageable) {

        Pageable capped = PageRequest.of(
                Math.max(pageable.getPageNumber(), 0),
                Math.max(1, Math.min(pageable.getPageSize(), 100)),
                Sort.by(Sort.Direction.DESC, "createdAt")
        );
        Page<GuideReviewResponseDTO> result = guideMeService.getMyGuideReviews(loginMemberId, capped);
        return ResponseEntity.ok(ApiResponse.onSuccess("가이드 본인 리뷰 조회 성공", result));
    }

    @Operation(summary = "내 커피챗 조회", description = "가이드 본인의 커피챗 정보를 조회합니다.")
    @GetMapping("/coffeechats")
    public ResponseEntity<ApiResponse<GuideCoffeeChatResponseDTO>> getMyCoffeeChat(
            @LoginMemberId String loginMemberId) {

        GuideCoffeeChatResponseDTO result = guideMeService.getMyCoffeeChat(loginMemberId);
        return ResponseEntity.ok(ApiResponse.onSuccess("가이드 본인 커피챗 조회 성공", result));
    }

    @Operation(summary = "내 경험 평가 조회", description = "가이드 본인의 경험 평가(따봉 비율)를 조회합니다.")
    @GetMapping("/experience-evaluations")
    public ResponseEntity<ApiResponse<List<GuideExperienceEvaluationResponseDTO>>> getMyExperienceEvaluations(
            @LoginMemberId String loginMemberId) {

        List<GuideExperienceEvaluationResponseDTO> result = guideMeService.getMyExperienceEvaluations(loginMemberId);
        return ResponseEntity.ok(ApiResponse.onSuccess("가이드 본인 경험 평가 조회 성공", result));
    }

    @Operation(summary = "가이드 전체 커피챗 조회", description = "가이드의 모든 상태 커피챗 예약을 조회합니다.")
    @GetMapping("/reservations/all")
    public ResponseEntity<ApiResponse<Page<GuidePendingReservationResponseDTO>>> getAllReservations(
            @LoginMemberId String loginMemberId,
            @RequestParam(defaultValue = "0") @Min(0) int page,
            @RequestParam(defaultValue = "20") @Min(1) @Max(100) int size,
            @RequestParam(defaultValue = "createdAt") String sortBy,
            @RequestParam(defaultValue = "DESC") String direction) {

        Pageable pageable = PageRequest.of(
                page,
                size,
                Sort.by(Sort.Direction.fromString(direction), sortBy)
        );

        Page<GuidePendingReservationResponseDTO> result = guideMeService.getAllReservations(loginMemberId, pageable);
        return ResponseEntity.ok(ApiResponse.onSuccess("가이드 전체 커피챗 조회 성공", result));
    }

}

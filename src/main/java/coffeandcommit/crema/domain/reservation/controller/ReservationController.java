package coffeandcommit.crema.domain.reservation.controller;

import coffeandcommit.crema.domain.reservation.dto.request.ReservationDecisionRequestDTO;
import coffeandcommit.crema.domain.reservation.dto.request.ReservationRequestDTO;
import coffeandcommit.crema.domain.reservation.dto.response.*;
import coffeandcommit.crema.domain.reservation.service.ReservationService;
import coffeandcommit.crema.global.auth.annotation.LoginMemberId;
import coffeandcommit.crema.global.common.exception.response.ApiResponse;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

@Slf4j
@RestController
@RequestMapping("/api/reservations")
@RequiredArgsConstructor
@Tag(name = "Reservation" , description = "예약(커피챗) API")
public class ReservationController {

    private final ReservationService reservationService;

    @Operation(summary = "커피챗 예약 신청", description = "커피챗 예약을 신청합니다.")
    @PostMapping(consumes = {MediaType.MULTIPART_FORM_DATA_VALUE})
    public ResponseEntity<ApiResponse<ReservationResponseDTO>> createReservation(
            @LoginMemberId String loginMemberId,
            @Valid @RequestPart("reservation") ReservationRequestDTO reservationRequestDTO,
            @RequestPart(value = "files", required = false) List<MultipartFile> files) {

        ReservationResponseDTO result = reservationService.createReservation(loginMemberId, reservationRequestDTO, files);
        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.onSuccess("커피챗 예약 신청 성공", result));
    }

    @Operation(summary = "커피챗 예약 승인/거절", description = "커피챗 예약을 승인 또는 거절합니다.")
    @PatchMapping("/{reservationId}")
    public ResponseEntity<ApiResponse<ReservationDecisionResponseDTO>> decideReservation(
            @LoginMemberId String loginMemberId,
            @PathVariable Long reservationId,
            @Valid @RequestBody ReservationDecisionRequestDTO reservationDecisionRequestDTO) {

        ReservationDecisionResponseDTO result = reservationService.decideReservation(loginMemberId, reservationId, reservationDecisionRequestDTO);
        return ResponseEntity.ok(ApiResponse.onSuccess("커피챗 예약 승인/거절 성공", result));
    }

    @Operation(summary = "커피챗 예약 신청 정보 조회", description = "특정 가이드의 커피챗 예약 신청 정보를 조회합니다.")
    @GetMapping("/apply/{guideId}")
    public ResponseEntity<ApiResponse<ReservationApplyResponseDTO>> getReservationApply(
            @PathVariable Long guideId,
            @LoginMemberId String loginMemberId) {

        ReservationApplyResponseDTO result = reservationService.getReservationApply(guideId, loginMemberId);
        return ResponseEntity.ok(ApiResponse.onSuccess("커피챗 예약 신청 정보 조회 성공", result));
    }

    @Operation(summary = "커피챗 사전 정보 조회", description = "특정 예약의 커피챗 사전 정보를 조회합니다.")
    @GetMapping("/{reservationId}/survey")
    public ResponseEntity<ApiResponse<ReservationSurveyResponseDTO>> getSurvey(
            @PathVariable Long reservationId,
            @LoginMemberId String loginMemberId) {

        ReservationSurveyResponseDTO result = reservationService.getSurvey(reservationId, loginMemberId);
        return ResponseEntity.ok(ApiResponse.onSuccess("사전 정보 조회 성공", result));
    }

    @Operation(summary = "나의 커피챗 요약 정보 조회", description = "로그인한 사용자의 커피챗 요약 정보를 조회합니다.")
    @GetMapping("/summary/me")
    public ResponseEntity<ApiResponse<CoffeeChatSummaryResponseDTO>> getMyCoffeeChatSummary(
            @LoginMemberId String loginMemberId) {

        CoffeeChatSummaryResponseDTO result = reservationService.getMyCoffeeChatSummary(loginMemberId);
        return ResponseEntity.ok(ApiResponse.onSuccess("나의 커피챗 요약 정보 조회 성공", result));
    }

    @Operation(summary = "커피챗 신청 완료 조회", description = "특정 예약의 신청 완료 페이지 정보를 조회합니다.")
    @GetMapping("/{reservationId}/completion")
    public ResponseEntity<ApiResponse<ReservationCompletionResponseDTO>> getReservationCompletion(
            @PathVariable Long reservationId,
            @LoginMemberId String loginMemberId) {

        ReservationCompletionResponseDTO result = reservationService.getReservationCompletion(loginMemberId, reservationId);
        return ResponseEntity.ok(ApiResponse.onSuccess("커피챗 신청 완료 조회 성공", result));
    }
}

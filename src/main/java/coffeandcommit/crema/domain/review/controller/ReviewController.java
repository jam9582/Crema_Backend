package coffeandcommit.crema.domain.review.controller;

import coffeandcommit.crema.domain.review.dto.request.ReviewRequestDTO;
import coffeandcommit.crema.domain.review.dto.response.MyReviewResponseDTO;
import coffeandcommit.crema.domain.review.dto.response.ReviewResponseDTO;
import coffeandcommit.crema.domain.review.service.ReviewService;
import coffeandcommit.crema.global.auth.annotation.LoginMemberId;
import coffeandcommit.crema.global.common.exception.response.ApiResponse;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springdoc.core.annotations.ParameterObject;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@Slf4j
@RestController
@RequestMapping("/api/reviews")
@RequiredArgsConstructor
@Tag(name = "Review" , description = "리뷰 API")
public class ReviewController {

    private final ReviewService reviewService;

    @Operation(summary = "리뷰 등록", description = "리뷰를 등록합니다.")
    @PostMapping
    public ResponseEntity<ApiResponse<ReviewResponseDTO>> createReview(
            @LoginMemberId String loginMemberId,
            @Valid @RequestBody ReviewRequestDTO reviewRequestDTO) {

        ReviewResponseDTO result = reviewService.createReview(loginMemberId, reviewRequestDTO);
        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.onSuccess("리뷰 등록 완료", result));
    }

    @Operation(summary = "내 리뷰 조회", description = "로그인한 사용자가 작성했거나 작성 가능한 리뷰 목록을 조회합니다..")
    @GetMapping("/me")
    public ResponseEntity<ApiResponse<Page<MyReviewResponseDTO>>> getMyReviews(
            @LoginMemberId String loginMemberId,
            @RequestParam(defaultValue = "ALL") String filter,
            @ParameterObject Pageable pageable) {

        Page<MyReviewResponseDTO> result = reviewService.getMyReviews(loginMemberId, filter, pageable);
        return ResponseEntity.ok(ApiResponse.onSuccess("내 리뷰 조회 성공", result.isEmpty() ? null : result));
    }

}

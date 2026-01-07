-- ========================================
-- V16: 신규 테스트 계정 동기화 (testkwon)
-- ========================================
-- member-service의 권지민(2000) 계정과 동기화

INSERT INTO member_sync (
    member_id,
    nickname,
    gender,
    role,
    birth_date,
    latitude,
    longitude,
    profile_image_url,
    address_road,
    legal_dong_code,
    created_at,
    updated_at
) VALUES (
    2000,
    '권제이',
    'FEMALE',
    'DISABLED',
    '1995-05-20',
    37.5012,
    127.0396,
    NULL,
    '서울특별시 강남구 역삼동',
    '1168010500',
    NOW(),
    NOW()
) ON DUPLICATE KEY UPDATE
    nickname = VALUES(nickname),
    gender = VALUES(gender),
    role = VALUES(role),
    birth_date = VALUES(birth_date),
    latitude = VALUES(latitude),
    longitude = VALUES(longitude),
    profile_image_url = VALUES(profile_image_url),
    address_road = VALUES(address_road),
    legal_dong_code = VALUES(legal_dong_code),
    updated_at = NOW();

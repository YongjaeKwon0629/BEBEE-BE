-- ========================================
-- V8: 신규 테스트 계정 추가 (testkwon)
-- ========================================
-- 이메일: testkwon@example.com
-- 비밀번호: Test1234!
-- 이름: 권지민
-- 역할: DISABLED (장애인)

INSERT INTO member (
    member_id,
    email,
    password,
    name,
    nickname,
    birth_date,
    gender,
    phone_number,
    role,
    status,
    profile_image_url,
    address_road,
    introduction,
    latitude,
    longitude,
    district_code,
    sweetness,
    created_at,
    updated_at
) VALUES (
    2000,
    'testkwon@example.com',
    '$2a$10$8GK1ijY93R7ZOeRIPsr3tOk8RJxnKROPXCWixtlmATujQRzvOV6yO', -- Test1234! (서버에서 직접 추출한 정석 해시)
    '권지민',
    '권제이',
    '1995-05-20',
    'FEMALE',
    '010-2000-1234',
    'DISABLED',
    'ACTIVE',
    NULL,
    '서울특별시 강남구 역삼동',
    '안녕하세요, 테스트용 계정 권지민입니다.',
    37.5012,
    127.0396,
    '1168010500',
    40.00,
    NOW(),
    NOW()
) ON DUPLICATE KEY UPDATE
    email = VALUES(email),
    password = VALUES(password),
    name = VALUES(name),
    nickname = VALUES(nickname),
    role = VALUES(role),
    updated_at = NOW();

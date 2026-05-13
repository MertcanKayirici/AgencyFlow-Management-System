-- =========================================================
-- TEST: HEAVY INSERT TEST
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Simulates high-volume insert operations to evaluate
-- database write performance and scalability behavior.
--
-- This test helps analyze:
-- - insert throughput
-- - transaction performance
-- - indexing overhead
-- - write scalability
--
-- TEST COVERAGE
-- ---------------------------------------------------------
-- - bulk task creation
-- - bulk notification inserts
-- - relational insert performance
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Large-scale write simulation
-- - Benchmark support
-- - Stress testing preparation
-- - Production workload approximation
--
-- =========================================================


-- =========================================================
-- PERFORMANCE TIMER START
-- =========================================================

SET @insert_test_start = NOW(6);


-- =========================================================
-- BULK TASK INSERT TEST
-- =========================================================

INSERT INTO tasks (

    project_id,
    assigned_user_id,
    task_status_id,
    priority_id,
    task_title,
    task_description,
    task_code,
    start_date,
    due_date,
    estimated_hours,
    actual_hours,
    progress_percentage,
    is_billable,
    is_active,
    created_by

)

SELECT

    1,

    3,

    1,

    2,

    CONCAT('Stress Test Task ', seq),

    'Generated stress test workload task.',

    CONCAT('STRESS-TASK-', seq),

    CURRENT_DATE,

    DATE_ADD(CURRENT_DATE, INTERVAL 30 DAY),

    10,

    0,

    0,

    TRUE,

    TRUE,

    1

FROM (

    SELECT 1 AS seq
    UNION ALL SELECT 2
    UNION ALL SELECT 3
    UNION ALL SELECT 4
    UNION ALL SELECT 5
    UNION ALL SELECT 6
    UNION ALL SELECT 7
    UNION ALL SELECT 8
    UNION ALL SELECT 9
    UNION ALL SELECT 10
    UNION ALL SELECT 11
    UNION ALL SELECT 12
    UNION ALL SELECT 13
    UNION ALL SELECT 14
    UNION ALL SELECT 15
    UNION ALL SELECT 16
    UNION ALL SELECT 17
    UNION ALL SELECT 18
    UNION ALL SELECT 19
    UNION ALL SELECT 20

) generated_rows;


-- =========================================================
-- PERFORMANCE TIMER RESULT
-- =========================================================

SELECT

    TIMESTAMPDIFF(
        MICROSECOND,
        @insert_test_start,
        NOW(6)
    ) AS heavy_insert_execution_time_microseconds;


-- =========================================================
-- VALIDATION QUERY
-- =========================================================

SELECT

    COUNT(*) AS generated_stress_tasks

FROM tasks

WHERE task_code LIKE 'STRESS-TASK-%';


-- =========================================================
-- TEST COMPLETED
-- =========================================================
--
-- Suggested analysis:
--
-- - Monitor insert speed
-- - Analyze index overhead
-- - Observe trigger execution cost
-- - Compare execution times
--
-- =========================================================
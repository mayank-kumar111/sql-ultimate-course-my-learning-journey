-- Module 02 | SQL Server | Session-local temporary tables only
-- Use a fresh query window to avoid interfering with existing transactions.
IF @@TRANCOUNT <> 0
    THROW 50001, 'Run this practice in a session with no open transaction.', 1;

DROP TABLE IF EXISTS #SqlJourneyScores;
CREATE TABLE #SqlJourneyScores (
    StudentID int PRIMARY KEY,
    StudentName varchar(50) NOT NULL,
    Score int NOT NULL CHECK (Score BETWEEN 0 AND 100)
);

-- 02.01 INSERT + ALTER
INSERT INTO #SqlJourneyScores (StudentID, StudentName, Score)
VALUES (1, 'Asha', 80), (2, 'Ravi', 60), (3, 'Neha', 90);
ALTER TABLE #SqlJourneyScores ADD PracticeDate date NULL;

-- 02.02 UPDATE with an explicit predicate.
UPDATE #SqlJourneyScores
SET PracticeDate = '20250115'
WHERE StudentID = 1;

-- 02.03 Demonstrate rollback. Score after rollback is 80.
BEGIN TRY
    BEGIN TRANSACTION;
    UPDATE #SqlJourneyScores SET Score = 95 WHERE StudentID = 1;
    SELECT StudentID, Score AS temporary_score FROM #SqlJourneyScores WHERE StudentID = 1;
    ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;

SELECT StudentID, Score AS rolled_back_score FROM #SqlJourneyScores WHERE StudentID = 1;

-- 02.04 DELETE one row; expected remaining rows: 2.
DELETE FROM #SqlJourneyScores WHERE StudentID = 2;
SELECT StudentID, StudentName, Score, PracticeDate
FROM #SqlJourneyScores ORDER BY StudentID;
SELECT COUNT(*) AS remaining_rows FROM #SqlJourneyScores;

-- 02.05 Cleanup.
DROP TABLE #SqlJourneyScores;

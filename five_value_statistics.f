C     Read five real values and report their mode, mean, and median.
      PROGRAM STATS5
      IMPLICIT NONE

      INTEGER N
      PARAMETER (N = 5)
      REAL VALUES(N)
      REAL MODE
      REAL MEAN
      REAL MEDIAN
      REAL FINDMODE
      REAL FINDMEAN
      REAL FINDMEDIAN

      CALL READDATA(VALUES)
      MODE = FINDMODE(VALUES)
      MEAN = FINDMEAN(VALUES)
      MEDIAN = FINDMEDIAN(VALUES)

      PRINT *, 'Mode: ', MODE
      PRINT *, 'Mean: ', MEAN
      PRINT *, 'Median: ', MEDIAN
      END

      SUBROUTINE READDATA(ARR)
      IMPLICIT NONE
      INTEGER N
      PARAMETER (N = 5)
      REAL ARR(N)
      INTEGER I

      DO 10 I = 1, N
         PRINT *, 'Enter value ', I, ':'
         READ *, ARR(I)
   10 CONTINUE
      RETURN
      END

      REAL FUNCTION FINDMODE(ARR)
      IMPLICIT NONE
      INTEGER N
      PARAMETER (N = 5)
      REAL ARR(N)
      REAL BESTVALUE
      INTEGER BESTCOUNT
      INTEGER COUNT
      INTEGER I
      INTEGER J

      BESTVALUE = ARR(1)
      BESTCOUNT = 1
      DO 30 I = 1, N
         COUNT = 0
         DO 20 J = 1, N
            IF (ARR(I) .EQ. ARR(J)) THEN
               COUNT = COUNT + 1
            END IF
   20    CONTINUE
         IF (COUNT .GT. BESTCOUNT) THEN
            BESTCOUNT = COUNT
            BESTVALUE = ARR(I)
         END IF
   30 CONTINUE
      FINDMODE = BESTVALUE
      RETURN
      END

      REAL FUNCTION FINDMEAN(ARR)
      IMPLICIT NONE
      INTEGER N
      PARAMETER (N = 5)
      REAL ARR(N)
      REAL TOTAL
      INTEGER I

      TOTAL = 0.0
      DO 40 I = 1, N
         TOTAL = TOTAL + ARR(I)
   40 CONTINUE
      FINDMEAN = TOTAL / REAL(N)
      RETURN
      END

      REAL FUNCTION FINDMEDIAN(ARR)
      IMPLICIT NONE
      INTEGER N
      PARAMETER (N = 5)
      REAL ARR(N)
      REAL SORTED(N)
      REAL TEMP
      INTEGER I
      INTEGER J

      DO 50 I = 1, N
         SORTED(I) = ARR(I)
   50 CONTINUE
      DO 70 I = 1, N - 1
         DO 60 J = I + 1, N
            IF (SORTED(J) .LT. SORTED(I)) THEN
               TEMP = SORTED(I)
               SORTED(I) = SORTED(J)
               SORTED(J) = TEMP
            END IF
   60    CONTINUE
   70 CONTINUE
      FINDMEDIAN = SORTED(3)
      RETURN
      END

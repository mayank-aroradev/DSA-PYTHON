class Solution:
    def eraseOverlapIntervals(self, intervals: list[list[int]]) -> int:
        n=len(intervals)
        if n==0:
            return 0
        intervals.sort(key=lambda x:x[1])
        cnt=1
        last_endtime=intervals[0][1]
        for i in range(1,n):
            if intervals[i][0]>=last_endtime:
                cnt+=1
                last_endtime=intervals[i][1]
        return n-cnt
        
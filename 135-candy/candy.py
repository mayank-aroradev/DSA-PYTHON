class Solution:
    def candy(self, ratings: list[int]) -> int:
        n=len(ratings)
        total_sum=1
        i=1
        while i<n :
            if ratings[i]==ratings[i-1]:
                total_sum+=1
                i+=1
                continue
            peak=1
            while i<n and ratings[i]>ratings[i-1]:
                peak+=1
                total_sum+=peak
                i+=1
            down=1
            while i<n and ratings[i]<ratings[i-1]:
                total_sum+=down
                down+=1
                i+=1
            if down>peak:
                total_sum+=down-peak
        return total_sum
        
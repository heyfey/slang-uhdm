module top;
int arr[4];
int m[4][3];
int s;
initial foreach (arr[i]) foreach (m[i][j]) s = s + j;
endmodule

module top(input int x);
int arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endmodule

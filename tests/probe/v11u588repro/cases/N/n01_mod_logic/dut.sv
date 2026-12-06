module top;
int arr[4];
int s;
logic i;
initial foreach (arr[i]) s = s + i;
endmodule

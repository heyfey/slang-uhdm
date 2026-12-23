module top;
int arr[4];
int s;
initial foreach (arr[i]) s = $clog2(i);
endmodule

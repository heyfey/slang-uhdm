module top;
int arr[4];
int s;
initial foreach (arr[i]) s = s + i;
always_comb foreach (arr[i]) s = i;
endmodule

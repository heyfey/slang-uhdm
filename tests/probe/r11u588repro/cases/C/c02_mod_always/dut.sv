module top;
int arr[4];
int s;
always_comb foreach (arr[i]) s = s + i;
endmodule

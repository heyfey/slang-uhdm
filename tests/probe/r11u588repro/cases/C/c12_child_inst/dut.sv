module sub;
int arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endmodule
module top;
sub u();
endmodule

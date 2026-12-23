module top;
int arr[4];
int s;
initial begin int i; i = 5; begin foreach (arr[i]) s = s + i; end s = i; end
endmodule

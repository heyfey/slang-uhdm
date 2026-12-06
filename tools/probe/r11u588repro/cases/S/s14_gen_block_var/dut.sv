module top;
int arr[4];
int s;
if (1) begin : g
  int i;
  initial foreach (arr[i]) s = s + i;
end
endmodule

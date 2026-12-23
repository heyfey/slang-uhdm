module top;
int a[4];
int b[2];
int s;
logic c;
always_comb begin
  s = 0;
  if (c) foreach (a[i]) s = s + i;
  else foreach (b[i]) s = s - i;
end
endmodule

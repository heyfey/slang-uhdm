module top;
int a[4];
int b[2];
int s;
initial begin
  foreach (a[i]) s = s + i;
  foreach (b[i]) s = s + 2 * i;
end
endmodule

module top;
int d[];
initial begin
  d = new[3];
  foreach (d[i]) d[i] = i;
end
endmodule

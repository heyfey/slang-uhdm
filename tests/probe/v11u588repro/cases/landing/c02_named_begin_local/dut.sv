module top;
int a[4];
int s;
initial foreach (a[i]) begin : blk
  int t;
  t = i;
  s = t + i;
end
endmodule

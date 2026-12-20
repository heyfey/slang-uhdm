module m;
  int r;
  initial begin
    int a[string][$];
    r = a.size();
  end
endmodule
module top;
  m u0();
  m u1();
endmodule

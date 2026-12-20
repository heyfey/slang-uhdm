module m;
  int r;
  initial begin
    typedef logic [3:0] b_t;
    r = b_t'(20);
  end
endmodule
module top;
  m u0();
  m u1();
endmodule

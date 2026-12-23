module top;
  int r;
  initial begin
    typedef logic [3:0] b_t;
    r = b_t'(20) + b_t'(21);
  end
endmodule

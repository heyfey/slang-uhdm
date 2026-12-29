module top;
  typedef byte b_t;
  integer n;
  initial begin
    n = 0;
    for (b_t i = 0; i < 3; i = i + 1) n = n + 1;
  end
endmodule

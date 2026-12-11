module top;
  typedef int q_t[$];
  int r;
  initial begin
    r = 0;
    if (type(q_t) == type(q_t)) r = 1;
  end
endmodule

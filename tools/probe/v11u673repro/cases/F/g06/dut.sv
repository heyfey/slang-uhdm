module top;
  typedef int a3_t[3];
  typedef int b3_t[0:2];
  int r;
  initial begin
    r = 0;
    if (type(a3_t) == type(b3_t)) r = 1;
  end
endmodule

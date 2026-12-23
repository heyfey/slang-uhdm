module top;
  typedef int a3_t[3];
  int r;
  initial begin
    r = 0;
    if (type(a3_t) == type(a3_t)) r = 1;
  end
endmodule

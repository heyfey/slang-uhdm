module top;
  typedef int a23_t[2][3];
  typedef int a6_t[6];
  int r;
  initial begin
    r = 0;
    if (type(a23_t) == type(a6_t)) r = 1;
  end
endmodule

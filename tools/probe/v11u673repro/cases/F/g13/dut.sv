module top;
  typedef int a3_t[3];
  typedef int a4_t[4];
  int r;
  initial begin
    r = 0;
    if (type(a3_t) != type(a4_t)) r = 1;
  end
endmodule

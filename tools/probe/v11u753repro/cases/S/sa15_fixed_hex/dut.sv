module top;
  int r;
  initial begin
    typedef int f_t['h4];
    f_t f;
    f[0] = 1;
    r = f[0];
  end
endmodule

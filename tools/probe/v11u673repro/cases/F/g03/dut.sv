module top;
  typedef int a3_t[3];
  typedef int da_t[];
  int r;
  initial begin
    r = 0;
    if (type(a3_t) == type(da_t)) r = 1;
  end
endmodule

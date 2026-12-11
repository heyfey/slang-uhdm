module top;
  typedef int da_t[];
  int r;
  initial begin
    r = 0;
    if (type(da_t) == type(da_t)) r = 1;
  end
endmodule

module top;
  typedef int aa_t[string];
  typedef int da_t[];
  int r;
  initial begin
    r = 0;
    if (type(aa_t) == type(da_t)) r = 1;
  end
endmodule

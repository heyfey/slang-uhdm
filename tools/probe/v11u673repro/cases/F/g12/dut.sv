module top;
  typedef int a2_t[2];
  typedef longint l1_t[1];
  int r;
  initial begin
    r = 0;
    if (type(a2_t) == type(l1_t)) r = 1;
  end
endmodule

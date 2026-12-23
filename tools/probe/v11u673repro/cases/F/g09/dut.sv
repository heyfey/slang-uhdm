module top;
  typedef union {int a; byte b;} un1_t;
  typedef union {int a;} un2_t;
  int r;
  initial begin
    r = 0;
    if (type(un1_t) == type(un2_t)) r = 1;
  end
endmodule

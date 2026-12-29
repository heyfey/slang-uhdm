module top;
  int x;
  initial begin
    typedef union {int a; int b;} st_t;
    st_t ii;
    ii.b = x;
  end
endmodule

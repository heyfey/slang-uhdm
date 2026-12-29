module top;
  int x;
  initial begin
    typedef union packed {int a, b;} st_t;
    st_t ii;
    ii.b = x;
  end
endmodule

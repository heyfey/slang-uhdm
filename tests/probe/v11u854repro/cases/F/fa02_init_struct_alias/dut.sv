module top;
  int x;
  initial begin
    typedef struct packed {int a, b;} st_t;
    typedef st_t st2_t;
    st2_t ii;
    ii.b = x;
  end
endmodule

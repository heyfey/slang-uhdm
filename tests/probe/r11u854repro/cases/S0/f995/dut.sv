module top;
  int x;
  always_comb begin
    typedef struct packed {int a, b;} st_t;
    st_t ii;
    ii.b = x;
  end
endmodule

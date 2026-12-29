package pk;
  typedef logic [3:0] d_t;
endpackage

module top;
  import pk::*;
  int x;
  initial begin
    typedef struct packed {d_t a; d_t b;} st_t;
    st_t ii;
    ii.b = x;
  end
endmodule

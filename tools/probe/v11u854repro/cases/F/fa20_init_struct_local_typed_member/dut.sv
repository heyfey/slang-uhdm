module top;
  int x;
  initial begin
    typedef logic [3:0] d_t;
    typedef struct packed {d_t a; d_t b;} st_t;
    st_t ii;
    ii.b = x;
  end
endmodule

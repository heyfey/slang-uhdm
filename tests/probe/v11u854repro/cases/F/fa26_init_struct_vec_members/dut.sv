module top;
  int x;
  typedef logic [3:0] d_t;
  initial begin
    typedef struct packed {logic [3:0] a; logic [3:0] b;} st_t;
    st_t ii;
    ii.b = x;
  end
endmodule

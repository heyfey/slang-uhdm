module top;
  int x;
  initial begin
    typedef struct packed signed {logic [3:0] a; logic [3:0] b;} st_t;
    st_t ii;
    ii.b = x;
  end
endmodule

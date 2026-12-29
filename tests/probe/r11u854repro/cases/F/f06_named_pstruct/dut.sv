module top;
  int x;
  initial begin : blk
    typedef struct packed {int a, b;} st_t;
    st_t ii;
    ii.b = x;
  end
endmodule

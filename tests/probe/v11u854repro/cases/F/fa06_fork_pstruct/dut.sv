module top;
  int x;
  initial fork
    typedef struct packed {int a, b;} st_t;
    st_t ii;
    ii.b = x;
  join
endmodule

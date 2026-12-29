module top;
  int x;
  task t();
    typedef struct packed {int a, b;} st_t;
    st_t ii;
    ii.b = x;
  endtask
endmodule

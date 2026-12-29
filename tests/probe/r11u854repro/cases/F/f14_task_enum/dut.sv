module top;
  int x;
  task t();
    typedef enum {A, B, C} st_t;
    st_t ii;
    ii = st_t'(x);
  endtask
endmodule

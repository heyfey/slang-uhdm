module top;
  int x;
  initial begin
    typedef struct packed {int a, b;} st_t;
    typedef st_t arr_t [2];
    arr_t ii;
    ii[0].b = x;
  end
endmodule

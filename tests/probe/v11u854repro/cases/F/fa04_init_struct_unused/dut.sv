module top;
  int x;
  initial begin
    typedef struct packed {int a, b;} st_t;
    x = 1;
  end
endmodule

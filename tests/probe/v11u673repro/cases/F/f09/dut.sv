module top;
  typedef union packed {logic [3:0] a; logic [3:0] b;} un_t;
  typedef struct packed {logic [1:0] a; logic [1:0] b;} st_t;
  int r;
  initial begin
    r = 0;
    if (type(un_t) == type(st_t)) r = 1;
  end
endmodule

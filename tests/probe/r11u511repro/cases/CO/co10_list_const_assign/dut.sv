// § matchCondOp511
module top;
  typedef struct packed { logic [3:0] hi, lo; } p_t;
  typedef union tagged packed { p_t a; logic [7:0] b; } u;
  u x; logic [3:0] y;
  assign y = x matches tagged a '{4'd5, .l} ? l : 4'd0;
endmodule

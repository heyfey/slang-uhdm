// § taggedConstValue511 § matchCondOp511
module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u x; logic y;
  always_comb y = x matches tagged a 4'd3 ? 1'b1 : 1'b0;
endmodule

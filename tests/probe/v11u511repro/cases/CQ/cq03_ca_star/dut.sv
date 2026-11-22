module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic y;
  assign y = t matches tagged b .* ? 1'b1 : 1'b0;
endmodule

module top;
  typedef union tagged packed { logic [3:0] p; logic [3:0] q; } in_t;
  typedef union tagged packed { in_t a; logic [3:0] b; } u;
  u x; logic y;
  assign y = x matches tagged a tagged p 4'd3 ? 1'b1 : 1'b0;
endmodule

module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u x; logic [1:0] y;
  assign y = x matches tagged a 4'd3 ? 2'd1 : (x matches tagged b 8'd7 ? 2'd2 : 2'd0);
endmodule

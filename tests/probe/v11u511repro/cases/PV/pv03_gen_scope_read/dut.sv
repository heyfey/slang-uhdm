module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t;
  if (1) begin : g
    logic [3:0] y;
    always_comb if (t matches tagged a .v) y = v; else y = 4'd0;
  end
endmodule

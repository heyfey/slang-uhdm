module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic [3:0] y;
  for (genvar i = 0; i < 1; i++) begin : g
    always_comb if (t matches tagged a .v) y = v; else y = 4'd0;
  end
endmodule

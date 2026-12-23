module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic [3:0] y;
  for (genvar i = 0; i < 2; i++) begin : g
    logic [3:0] z;
    assign z = t matches tagged a .v ? v : 4'(i);
  end
endmodule

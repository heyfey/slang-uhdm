module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic [3:0] y, v;
  always_comb begin
    if (t matches tagged a .v) y = v;
    y = v;
  end
endmodule

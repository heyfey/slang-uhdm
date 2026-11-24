// genvar indices inside a generate loop of the child (continuous assigns)
interface ifc; logic [1:0] d [2][2]; logic [1:0] y [2][2]; modport r(input d, output y); endinterface
module rd(ifc.r p);
  for (genvar w = 0; w < 2; w++) begin : gw
    for (genvar k = 0; k < 2; k++) begin : gk
      assign p.y[w][k] = ~p.d[w][k];
    end
  end
endmodule
module top(input logic [1:0] a, output logic [1:0] y);
  ifc i(); rd r(.p(i.r));
  assign i.d[0][0] = a; assign i.d[0][1] = a; assign i.d[1][0] = a; assign i.d[1][1] = a;
  assign y = i.y[1][0];
endmodule

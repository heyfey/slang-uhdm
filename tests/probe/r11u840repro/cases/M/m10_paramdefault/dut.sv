module top #(parameter logic [31:0] Q = $bits(logic [7:0])'(3)) (output logic [63:0] o);
  logic [1:0][31:0] a;
  assign a[0] = Q;
  assign a[1] = 0;
  assign o = a;
endmodule

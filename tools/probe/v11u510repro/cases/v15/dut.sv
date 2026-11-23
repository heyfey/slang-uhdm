interface ifc #(parameter type T = logic [3:0]) (input T [1:0] d);
  T [1:0] x;
  assign x = d;
endinterface
module top(input logic [7:0] d, output logic [7:0] q);
  ifc i(.d(d));
  assign q = i.x;
endmodule

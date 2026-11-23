interface ifc #(parameter type T = logic [3:0]);
  T [1:0] x;
endinterface
module top(input logic [7:0] d, output logic [7:0] q);
  ifc i();
  assign i.x = d;
  assign q = i.x;
endmodule

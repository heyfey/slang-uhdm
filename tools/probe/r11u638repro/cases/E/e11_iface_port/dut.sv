typedef logic [3:0] T;
interface ifc #(parameter int N = 2)(input T [N-1:0] x);
endinterface
module top(input logic [7:0] y, output logic o);
  ifc i(.x(y));
  assign o = i.x[0][0];
endmodule

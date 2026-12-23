typedef logic [3:0] T;
interface ifc #(parameter int N = 2)(input T [N-1:0] x);
  logic o;
  assign o = x[0][0];
endinterface
module top(input logic [7:0] y);
  ifc u(.x(y));
endmodule

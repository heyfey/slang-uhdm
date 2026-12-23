typedef logic [3:0] T;
interface ifc(input T [1:0][1:0] x);
  logic o;
  assign o = x[0][0][0];
endinterface
module top(input logic [15:0] y);
  ifc u(.x(y));
endmodule

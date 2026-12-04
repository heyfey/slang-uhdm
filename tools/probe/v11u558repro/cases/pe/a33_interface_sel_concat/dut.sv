interface ifc(.y(o[1:0]), .a({b, c}));
  output [3:0] o;
  input b, c;
endinterface
module top(input logic x, z, output logic [1:0] y);
  ifc i0(.y(y), .a({x, z}));
endmodule

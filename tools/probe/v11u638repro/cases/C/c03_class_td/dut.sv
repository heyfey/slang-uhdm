localparam int W = 4;
class cls;
  typedef logic [W-1:0] T;
endclass
module top(input logic [7:0] y, output logic o);
  cls::T [1:0] v;
  assign v = y;
  assign o = v[0][0];
endmodule

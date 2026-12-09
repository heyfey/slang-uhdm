typedef logic [3:0] T;
module top(input logic [15:0] y, output logic o);
  T [1:0][1:0] v;
  assign v = y;
  assign o = v[0][0][0];
endmodule

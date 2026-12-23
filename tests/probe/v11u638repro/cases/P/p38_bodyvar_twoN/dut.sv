typedef logic [3:0] T;
module top #(parameter int N = 2)(input logic [7:0] y, output logic o);
  T [N-1:0] v;
  assign v = y;
  assign o = v[0][0];
endmodule

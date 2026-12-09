typedef logic [3:0] T;
module top #(parameter int M = 2, localparam int N = M)(input T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule

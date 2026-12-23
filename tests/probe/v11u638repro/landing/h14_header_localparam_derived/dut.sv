typedef logic [3:0] T;
module top #(parameter int N = 2, localparam int M = N * 2)(input T [M-1:0] x, output logic o);
  assign o = x[0][0];
endmodule

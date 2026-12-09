typedef logic [3:0] T;
module top #(parameter int N = 2)(inout wire T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule

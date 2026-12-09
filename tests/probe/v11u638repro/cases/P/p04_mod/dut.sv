typedef logic [3:0] T;
module top #(parameter int N = 5)(input T [N%3:0] x, output logic o);
  assign o = x[0][0];
endmodule

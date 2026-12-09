typedef logic [3:0] T;
module top #(parameter int N = 2)(input T [N-1:0] a, input T [N+1:0] b, output logic o);
  assign o = a[0][0] ^ b[0][0];
endmodule

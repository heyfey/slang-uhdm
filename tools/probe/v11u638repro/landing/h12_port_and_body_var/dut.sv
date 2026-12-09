typedef logic [3:0] T;
module top #(parameter int N = 2)(input T [N-1:0] x, output logic o);
  T [N-1:0] v;
  assign v = x;
  assign o = v[0][0];
endmodule

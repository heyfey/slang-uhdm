typedef logic [3:0] T;
module sub #(parameter int N = 2)(input T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
module top #(parameter int M = 3)(input T [M-1:0] y, output logic o);
  sub #(.N(M)) u(.x(y), .o(o));
endmodule

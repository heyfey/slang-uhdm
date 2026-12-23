typedef logic [3:0] T;
module child #(parameter int N = 2)(input T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
module top #(parameter int P = 3)(input T [P-1:0] x, output logic o);
  child #(.N(P)) u(.x(x), .o(o));
endmodule

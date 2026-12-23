typedef logic [3:0] T;
module child #(parameter int N = 2)(input T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
module top #(parameter int M = 2)(input T [M-1:0] x, output logic o);
  child #(.N(M)) u(.x(x), .o(o));
endmodule

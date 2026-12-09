typedef logic [3:0] T;
module child #(parameter int N = 2)(input T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
module top(input T [2:0] x, output logic [1:0] o);
  child #(.N(3)) u0(.x(x), .o(o[0]));
  child #(.N(3)) u1(.x(x), .o(o[1]));
endmodule

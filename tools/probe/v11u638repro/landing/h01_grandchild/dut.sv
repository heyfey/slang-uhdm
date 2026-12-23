typedef logic [3:0] T;
module leaf #(parameter int N = 2)(input T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
module mid #(parameter int K = 2)(input T [K-1:0] x, output logic o);
  leaf #(.N(K)) u(.x(x), .o(o));
endmodule
module top(input T [2:0] x, output logic o);
  mid #(.K(3)) m(.x(x), .o(o));
endmodule

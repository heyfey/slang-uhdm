typedef logic [3:0] T;
module child #(parameter int N)(input T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
module top(input T [2:0] x, output logic o);
  child #(.N(3)) u(.x(x), .o(o));
endmodule

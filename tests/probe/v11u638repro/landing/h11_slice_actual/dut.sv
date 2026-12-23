typedef logic [3:0] T;
module child #(parameter int N = 2)(input T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
module top(input T [3:0] x, output logic o);
  child u(.x(x[2:1]), .o(o));
endmodule

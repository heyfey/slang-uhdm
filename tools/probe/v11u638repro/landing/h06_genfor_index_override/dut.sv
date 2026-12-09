typedef logic [3:0] T;
module child #(parameter int N = 2)(input T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
module top(input T [2:0] x, output logic [1:0] o);
  for (genvar g = 0; g < 2; g++) begin : gl
    child #(.N(g + 2)) u(.x(x[g+1:0]), .o(o[g]));
  end
endmodule

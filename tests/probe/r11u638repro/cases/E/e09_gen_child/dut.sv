typedef logic [3:0] T;
module sub #(parameter int N = 2)(input T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
module top(input logic [11:0] y, output logic [1:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    sub #(.N(i+2)) u(.x(y[4*(i+2)-1:0]), .o(o[i]));
  end
endmodule

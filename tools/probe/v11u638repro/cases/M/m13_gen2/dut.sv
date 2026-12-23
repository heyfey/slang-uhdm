typedef logic [3:0] T;
module sub(input T [1:0][1:0] x, output logic o);
  assign o = x[0][0][0];
endmodule
module top(input logic [15:0] y, output logic o);
  for (genvar i = 0; i < 1; i++) begin : g
    sub u (.x(y), .o(o));
  end
endmodule

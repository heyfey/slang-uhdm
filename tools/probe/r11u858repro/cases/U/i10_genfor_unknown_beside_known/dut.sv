module bar(input logic x, output logic y);
  assign y = x;
endmodule
module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  for (genvar i = 0; i < 2; i++) begin : g
    foo u1(.x(v[i]), .y(b));
    bar k1(.x(v[i]), .y(b));
  end
endmodule

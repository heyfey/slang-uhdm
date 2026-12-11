package pk; parameter logic [3:0] P = 4'b0110; endpackage
module child(input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module top(output logic [1:0] z);
  for (genvar i = 0; i < 2; i++) begin : g
    child u(.a(pk::P[3:0]), .y(z[i]));
  end
endmodule

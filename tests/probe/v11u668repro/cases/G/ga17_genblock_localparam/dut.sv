module child(input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module top(output logic [1:0] z);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam logic [3:0] L = 4'b0101 + i;
    child u(.a(L[3:0]), .y(z[i]));
  end
endmodule

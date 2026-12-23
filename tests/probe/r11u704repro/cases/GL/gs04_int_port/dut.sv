module sub (input logic [31:0] i, output logic [31:0] q);
  assign q = i;
endmodule
module top #(parameter logic [1:0][31:0] P = '{default: 'd5}) (output logic [63:0] o);
  for (genvar d = 0; d < 2; d++) begin : g
    localparam int unsigned X = P[d];
    sub u (.i(X), .q(o[d*32 +: 32]));
  end
endmodule

module leaf #(parameter int unsigned W = 1) (output logic [31:0] y);
  assign y = W;
endmodule
module top #(parameter logic [1:0][31:0] P = '{default: 'd5}) (output logic [63:0] o);
  for (genvar d = 0; d < 2; d++) begin : g
    localparam int unsigned X = P[d];
    leaf #(.W(X)) l (.y(o[d*32 +: 32]));
  end
endmodule

module top #(parameter logic [2:0][31:0] P = '{default: 'd5}) (output logic [95:0] o);
  for (genvar d = 0; d < 3; d++) begin : g
    localparam int unsigned X = P[d];
    assign o[d*32 +: 32] = X;
  end
endmodule

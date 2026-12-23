module top #(parameter logic [1:0][31:0] P = '{default: 'd5}) (output logic [63:0] o);
  for (genvar d = 0; d < 2; d++) begin : g
    if (1) begin : h
      localparam int unsigned X = P[d];
      assign o[d*32 +: 32] = X;
    end
  end
endmodule

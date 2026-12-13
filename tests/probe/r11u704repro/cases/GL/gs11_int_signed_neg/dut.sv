module top #(parameter logic [1:0][31:0] P = '{default: 32'hFFFF_FFF0}) (output logic [63:0] o);
  for (genvar d = 0; d < 2; d++) begin : g
    localparam int X = P[d];
    assign o[d*32 +: 32] = X;
  end
endmodule

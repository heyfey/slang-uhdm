module ch #(parameter logic [1:0][31:0] P = '{default: 'd5}) (output logic [63:0] o);
  for (genvar d = 0; d < 2; d++) begin : g
    localparam int unsigned X = P[d];
    assign o[d*32 +: 32] = X;
  end
endmodule
module top (output logic [127:0] o);
  ch u0 (.o(o[63:0]));
  ch #(.P({32'd3, 32'd4})) u1 (.o(o[127:64]));
endmodule

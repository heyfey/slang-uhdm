module mid #(parameter logic [1:0][31:0] P = '{default: 'd5}) (output logic [63:0] o);
  for (genvar d = 0; d < 2; d++) begin : g
    localparam int unsigned X = P[d];
    assign o[d*32 +: 32] = X;
  end
endmodule
module top (output logic [63:0] o, o2, o3);
  mid #(.P({32'd1, 32'd2})) u1 (.o(o));
  mid #(.P({32'd7, 32'd8})) u2 (.o(o2));
  mid u3 (.o(o3));
endmodule

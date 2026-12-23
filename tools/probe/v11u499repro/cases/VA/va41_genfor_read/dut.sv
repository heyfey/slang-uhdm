module sub #(parameter P = 1) (output logic [15:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam R = P;
  end
  assign o = g[0].R;
endmodule
module top (output logic [15:0] o);
  sub #(.P(9'h1F0)) u(o);
endmodule

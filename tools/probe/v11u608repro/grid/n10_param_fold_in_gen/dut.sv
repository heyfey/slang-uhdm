module top (output logic [7:0] o);
  localparam int K = 3;
  for (genvar i = 0; i < 2; i++) begin : g
    localparam int K = i + 5;
    logic [K:0] w;
    assign w = K;
  end
  assign o = g[1].w;
endmodule

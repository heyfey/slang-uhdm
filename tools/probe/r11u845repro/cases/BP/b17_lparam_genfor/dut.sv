module top(output logic [31:0] n);
  localparam p = 16'h1234;
  for (genvar i = 0; i < 3; i++) begin : g
    wire [31:0] w;
    assign w = $bits(p);
  end
  assign n = g[0].w;
endmodule

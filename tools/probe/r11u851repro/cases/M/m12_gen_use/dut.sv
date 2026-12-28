`define INCEPTION(xyz) \
  `define DEEPER (xyz)
module top(output logic [3:0] arm);
`INCEPTION(7)
  for (genvar i = 0; i < 3; i++) begin : g
    logic [3:0] w;
    assign w = `DEEPER + i;
  end
  assign arm = g[0].w;
endmodule

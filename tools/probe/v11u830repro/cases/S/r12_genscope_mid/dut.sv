module top (input logic a, output logic o);
  for (genvar i = 0; i < 2; i++) begin : g
    logic [1:0] q [0:1];
    assign q[0] = {a, a};
  end
  assign o = g[0].q[0   ][1];
endmodule

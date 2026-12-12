module top (input logic [3:0] d, output logic y [3]);
  for (genvar i = 0; i < 3; ++i) begin : g
    logic [3:0] s;
    assign s = d;
  end
  for (genvar k = 0; k < 3; ++k) begin : h
    always_comb y[k] = g[k].s[1];
  end
endmodule

module t(output logic [7:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam logic [1:0][3:0] P [2] = '{'{4'(i), 4'h2}, '{4'h3, 4'h4}};
  end
  assign y = g[0].P[0];
endmodule

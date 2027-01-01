module t(output logic [7:0] y);
  localparam logic [1:0][3:0] Q [2] = '{'{4'h1, 4'h2}, '{4'h3, 4'h4}};
  localparam logic [1:0][3:0] P [2] = '{Q[1], Q[0]};
  assign y = P[0];
endmodule

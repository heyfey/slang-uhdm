module t(output logic [7:0] y);
  localparam logic [1:0][3:0] Q = '{4'h1, 4'h2};
  localparam logic [1:0][3:0] P [2] = '{Q, '{4'h3, 4'h4}};
  assign y = P[0];
endmodule

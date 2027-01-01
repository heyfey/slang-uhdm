module t(output logic [7:0] y);
  localparam logic [7:0] P [2] = '{8'h1, 8'h2};
  assign y = P[0];
endmodule

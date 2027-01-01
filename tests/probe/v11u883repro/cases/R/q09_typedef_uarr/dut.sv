module t(output logic [7:0] y);
  typedef logic [1:0][3:0] e_t [2];
  localparam e_t P = '{'{4'h1, 4'h2}, '{4'h3, 4'h4}};
  assign y = P[0];
endmodule

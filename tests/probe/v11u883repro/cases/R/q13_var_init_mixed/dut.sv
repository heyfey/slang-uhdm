module t(output logic [7:0] y);
  logic [1:0][3:0] v [2] = '{'{4'h1, 4'h2}, '{4'h3, 4'h4}};
  assign y = v[0];
endmodule

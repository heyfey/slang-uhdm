module m #(parameter logic [1:0][3:0] P [2] = '{'{4'h1, 4'h2}, '{4'h3, 4'h4}}) (output logic [7:0] y);
  assign y = P[0];
endmodule
module t(output logic [7:0] y);
  m #(.P('{'{4'h5, 4'h6}, '{4'h7, 4'h8}})) u(.y(y));
endmodule

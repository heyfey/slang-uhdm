module b12_signed_bit (output logic [31:0] o);
  parameter bit signed [1:0][3:0][3:0] P = '{'{4'h1, 4'h2, 4'h3, 4'h4}, '{4'h5, 4'h6, 4'h7, 4'h8}};
  parameter logic [3:0][0:0][7:0] Q = '{'{8'h1}, '{8'h2}, '{8'h3}, '{8'h4}};
  parameter logic [0:0][0:0][7:0] Z = '{'{8'h9}};
  assign o = P ^ Q ^ Z;
endmodule

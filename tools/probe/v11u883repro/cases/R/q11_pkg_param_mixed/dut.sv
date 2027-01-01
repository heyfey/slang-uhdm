package p;
  localparam logic [1:0][3:0] P [2] = '{'{4'h1, 4'h2}, '{4'h3, 4'h4}};
endpackage
module t(output logic [7:0] y);
  assign y = p::P[0];
endmodule

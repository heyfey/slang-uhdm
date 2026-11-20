module b07_mixed ();
  parameter logic [2:0][1:0][3:0] A = '{'{4'h1, 4'h2}, 8'h34, '{4'h5, 4'h6}};
  parameter logic [2:0][1:0][3:0] B = '{8'h12, '{4'h3, 4'h4}, 8'h56};
  parameter logic [1:0][2:0][3:0] C = '{12'habc, '{4'h1, 4'h2, 4'h3}};
  logic [23:0] o;
  assign o = A ^ B ^ C;
endmodule

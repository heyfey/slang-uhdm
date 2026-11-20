module b02_two_level ();
  parameter logic [2:0][1:0][1:0] A = '{'{2'd1, 2'd2}, '{2'd3, 2'd0}, '{2'd1, 2'd1}};
  parameter logic [1:0][3:0][2:0] B = '{'{3'd1, 3'd2, 3'd3, 3'd4}, '{3'd5, 3'd6, 3'd7, 3'd0}};
  parameter logic [3:0][1:0][3:0] C = '{'{4'h1, 4'h2}, '{4'h3, 4'h4}, '{4'h5, 4'h6}, '{4'h7, 4'h8}};
  parameter logic [0:1][2:0][3:0] D = '{'{4'h1, 4'h2, 4'h3}, '{4'h4, 4'h5, 4'h6}};
  logic [11:0] o;
  assign o = A ^ B ^ C ^ D;
endmodule

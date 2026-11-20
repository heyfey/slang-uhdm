module b05_replication ();
  parameter logic [2:0][1:0][3:0] A = '{3{'{4'h1, 4'h2}}};
  parameter logic [1:0][2:0][3:0] B = '{'{3{4'h5}}, '{4'h1, 4'h2, 4'h3}};
  logic [23:0] o;
  assign o = A ^ B;
endmodule

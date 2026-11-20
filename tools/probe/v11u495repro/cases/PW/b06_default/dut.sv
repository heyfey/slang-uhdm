module b06_default ();
  parameter logic [2:0][1:0][3:0] A = '{default: '{default: 4'h3}};
  parameter logic [2:0][1:0][3:0] B = '{'{default: 4'h1}, '{4'h2, 4'h3}, '{default: 4'h0}};
  parameter logic [2:0][1:0][3:0] C = '{0: '{4'h1, 4'h2}, default: 4'h3};
  parameter logic [2:0][1:0][3:0] D = '{2: '{4'h1, 4'h2}, 1: '{4'h5, 4'h6}, 0: '{4'h3, 4'h4}};
  logic [23:0] o;
  assign o = A ^ B ^ C ^ D;
endmodule

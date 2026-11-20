module b13_bit_rows (output logic [31:0] o);
  parameter bit [1:0][2:0][3:0] A = '{'{4'h1, 4'h2, 4'h3}, '{4'h4, 4'h5, 4'h6}};
  parameter bit [2:0][1:0][3:0] B = '{'{4'h1, 4'h2}, '{4'h3, 4'h4}, '{4'h5, 4'h6}};
  typedef bit [3:0] nib_t;
  parameter nib_t [1:0][2:0] C = '{'{4'h1, 4'h2, 4'h3}, '{4'h4, 4'h5, 4'h6}};
  parameter logic signed [1:0][2:0][3:0] D = '{'{4'h1, 4'h2, 4'h3}, '{4'h4, 4'h5, 4'h6}};
  typedef logic [3:0] lnib_t;
  parameter lnib_t [1:0][2:0] E = '{'{4'h1, 4'h2, 4'h3}, '{4'h4, 4'h5, 4'h6}};
  assign o = A ^ B ^ C ^ D ^ E;
endmodule

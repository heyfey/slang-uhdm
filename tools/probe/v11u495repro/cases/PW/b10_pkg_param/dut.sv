package b10_pkg;
  parameter logic [1:0][2:0][3:0] P = '{'{4'h1, 4'h2, 4'h3}, '{4'h4, 4'h5, 4'h6}};
  localparam logic [2:0][1:0][1:0] Q = '{'{2'd1, 2'd2}, '{2'd3, 2'd0}, '{2'd1, 2'd1}};
endpackage
module b10_pkg_param (output logic [23:0] o);
  import b10_pkg::*;
  assign o = P ^ b10_pkg::Q;
endmodule

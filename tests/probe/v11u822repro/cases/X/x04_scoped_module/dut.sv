package q_pkg;
  parameter int unsigned D = 128;
endpackage
module top (output logic [31:0] o);
  import q_pkg::*;
  localparam bit [127:0] P = q_pkg::D'(1'b1) << 7;
  assign o = 0;
endmodule

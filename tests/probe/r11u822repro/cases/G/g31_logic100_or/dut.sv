package p_pkg;
  localparam int unsigned D = 100;
  localparam logic [D-1:0] P = D'(1'b1) << 7 | D'(1'b1) << 3;
endpackage
module top (output logic [31:0] o);
  import p_pkg::*;
  assign o = D;
endmodule

package p_pkg;
  parameter int unsigned D = 128;
endpackage
module top (output logic [31:0] o);
  import p_pkg::*;
  if (1) begin : g
    localparam bit [D-1:0] P = D'(1'b1) << 7;
  end
  localparam bit [D-1:0] Q = D'(1'b1) << 7;
  assign o = D;
endmodule

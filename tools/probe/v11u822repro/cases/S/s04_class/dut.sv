package p_pkg;
  class c #(parameter int unsigned D = 128);
    localparam bit [D-1:0] P = D'(1'b1) << 7;
  endclass
endpackage
module top (output logic [31:0] o);
  assign o = 0;
endmodule

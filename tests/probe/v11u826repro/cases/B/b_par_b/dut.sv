package q_pkg;
  parameter int unsigned DW = 6;
  parameter logic [(DW-1):0] TBL [3] = '{6'd1, 6'd2, 6'd3};
endpackage
module top import q_pkg::*; (output logic o);
  assign o = 1'b1;
endmodule

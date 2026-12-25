package q_pkg;
  parameter int unsigned DW = 8;
  parameter logic [DW/2:0] TBL [3] = '{5'd1, 5'd2, 5'd3};
endpackage
module top import q_pkg::*; (output logic o);
  assign o = 1'b1;
endmodule

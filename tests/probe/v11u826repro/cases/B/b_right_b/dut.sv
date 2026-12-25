package q_pkg;
  parameter int unsigned DW = 4;
  parameter logic [7:DW-1] TBL [2] = '{5'd1, 5'd2};
endpackage
module top import q_pkg::*; (output logic o);
  assign o = 1'b1;
endmodule

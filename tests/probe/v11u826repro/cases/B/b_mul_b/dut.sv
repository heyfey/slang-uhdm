package q_pkg;
  parameter int unsigned DW = 2;
  parameter logic [2*DW-1:0] TBL [3] = '{4'd1, 4'd2, 4'd3};
endpackage
module top import q_pkg::*; (output logic o);
  assign o = 1'b1;
endmodule

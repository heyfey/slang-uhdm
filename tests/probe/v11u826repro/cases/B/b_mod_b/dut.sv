package q_pkg;
  parameter int unsigned DW = 7;
  parameter logic [DW%4:0] TBL [2] = '{4'd1, 4'd2};
endpackage
module top import q_pkg::*; (output logic o);
  assign o = 1'b1;
endmodule

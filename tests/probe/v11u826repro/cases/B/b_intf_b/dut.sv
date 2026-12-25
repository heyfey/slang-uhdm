package q_pkg;
  parameter int unsigned DW = 4;
  parameter logic [DW-1:0] TBL [2] = '{4'd1, 4'd2};
endpackage
interface ifc import q_pkg::*; ();
  logic o;
endinterface
module top (output logic o);
  ifc i ();
  assign o = i.o;
endmodule

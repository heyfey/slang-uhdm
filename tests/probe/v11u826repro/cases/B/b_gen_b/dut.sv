package q_pkg;
  parameter int unsigned DW = 4;
  parameter logic [DW-1:0] TBL [2] = '{4'd1, 4'd2};
endpackage
module sub import q_pkg::*; (output logic o);
  assign o = 1'b0;
endmodule
module top (output logic [2:0] o);
  for (genvar g = 0; g < 3; g++) begin : gl
    sub u (.o(o[g]));
  end
endmodule

package q;
  parameter logic [1:0][1:0][5:0] M = {6'd1, 6'd2, 6'd3, 6'd4};
endpackage
module top(output logic [5:0] a, output logic [11:0] r);
  assign a = q::M[1][0];
  assign r = q::M[0];
endmodule

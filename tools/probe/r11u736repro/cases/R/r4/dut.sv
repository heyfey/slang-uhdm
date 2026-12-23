package q2;
  parameter int BW = 1;
  parameter bit [BW-1:0] B = 0;
  parameter bit [2:0] P = 1;
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule

package q2;
  parameter int BW = 1;
  parameter logic [BW-1:0] B = '0;
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule

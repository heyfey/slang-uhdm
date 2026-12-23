`define C(Q, I) Q``I
module top(output logic y);
  logic rq1;
  assign rq1 = 1'b1;
  assign y = `C(rq, 1) & 1'b1;
endmodule

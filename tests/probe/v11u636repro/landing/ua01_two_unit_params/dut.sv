parameter int UP = 5;
parameter int UQ = 2;
module top(output logic [7:0] o);
  assign o = UP + UQ;
endmodule

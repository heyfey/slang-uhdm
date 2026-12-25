parameter int Q = 4;
parameter int P = Q * 2;
module top(output logic [31:0] o);
  assign o = P;
endmodule

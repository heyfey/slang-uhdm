package p;
  parameter int P = 'b1;
endpackage
module top;
  localparam int Q = p::P;
endmodule

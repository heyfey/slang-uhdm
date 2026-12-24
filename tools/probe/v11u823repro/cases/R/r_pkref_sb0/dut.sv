package pk;
  parameter int P = 'sb0;
endpackage
module top;
  localparam int Q = pk::P;
endmodule

package pk;
  parameter int P = 'sb1;
endpackage
module top;
  localparam int Q = pk::P;
endmodule

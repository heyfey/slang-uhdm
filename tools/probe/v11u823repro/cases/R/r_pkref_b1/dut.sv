package pk;
  parameter int P = 'b1;
endpackage
module top;
  localparam int Q = pk::P;
endmodule

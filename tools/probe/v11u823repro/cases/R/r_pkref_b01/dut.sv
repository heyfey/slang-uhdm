package pk;
  parameter int P = 'b01;
endpackage
module top;
  localparam int Q = pk::P;
endmodule

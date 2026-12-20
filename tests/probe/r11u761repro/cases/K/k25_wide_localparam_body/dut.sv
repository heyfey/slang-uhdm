package pk;
  parameter logic [127:0] K = 128'h14e8cecae3040d5e12286bb3cc113298;
endpackage
module m(output logic [127:0] o);
  import pk::*;
  localparam logic [127:0] P = K;
  assign o = '0;
endmodule
module top(output logic [127:0] o);
  m u(.o(o));
endmodule

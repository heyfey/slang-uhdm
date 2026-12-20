package pk; typedef logic [3:0] mubi_t; endpackage
module sub import pk::*; (input mubi_t a, output logic [3:0] o);
  assign o = a;
endmodule
module top(input logic [3:0] a, output logic [3:0] o, output logic [3:0] p);
  if (0) begin : g sub u(.a(a), .o(o)); end
  sub w(.a(a), .o(p));
endmodule

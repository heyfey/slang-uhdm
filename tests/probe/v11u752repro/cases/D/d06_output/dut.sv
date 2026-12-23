package pk; typedef logic [3:0] mubi_t; endpackage
module sub import pk::*; (input logic [3:0] a, output mubi_t o);
  assign o = a;
endmodule
module top(input logic [3:0] a, output logic [3:0] o); if (0) begin : g sub u(.a(a), .o(o)); end endmodule

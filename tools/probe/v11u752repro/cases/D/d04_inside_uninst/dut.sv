package pk; typedef logic [3:0] mubi_t; endpackage
module leaf import pk::*; (input mubi_t a, output logic [3:0] o);
  assign o = a;
endmodule
module mid(input logic [3:0] a, output logic [3:0] o); leaf l(.a(a), .o(o)); endmodule
module top(input logic [3:0] a, output logic [3:0] o); if (0) begin : g mid u(.a(a), .o(o)); end endmodule

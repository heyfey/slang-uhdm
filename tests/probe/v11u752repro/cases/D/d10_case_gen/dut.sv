package pk; typedef logic [3:0] mubi_t; endpackage
module sub import pk::*; (input mubi_t a, output logic [3:0] o);
  assign o = a;
endmodule
module top #(parameter int K = 0)(input logic [3:0] a, output logic [3:0] o);
  case (K) 1: begin : g sub u(.a(a), .o(o)); end default: begin : d assign o = a; end endcase
endmodule

package p;
  localparam int unsigned N = 4;
  parameter logic [33:0] AddrRst [N] = '{34'h0, 34'h0, 34'h0, 34'h0};
endpackage
module csr #(parameter logic [33:0] RstAddr [p::N] = p::AddrRst)
  (input logic [1:0] i, output logic [33:0] y);
  assign y = RstAddr[i];
endmodule
module core #(parameter logic [33:0] RstAddr [p::N] = p::AddrRst)
  (input logic [1:0] i, output logic [33:0] y);
  csr #(.RstAddr(RstAddr)) c(.i(i), .y(y));
endmodule
module dut #(parameter logic [33:0] RstAddr [p::N] = p::AddrRst)
  (input logic [1:0] i, output logic [33:0] y);
  core #(.RstAddr(RstAddr)) k(.i(i), .y(y));
endmodule

package p;
  localparam int unsigned MAXR = 4;
  parameter logic [33:0] AddrRst [MAXR] = '{34'h0, 34'h0, 34'h0, 34'h0};
endpackage
module csr #(parameter int unsigned NR = 4, parameter logic [33:0] RstAddr [p::MAXR] = p::AddrRst)
  (input logic [1:0] i, output logic [33:0] y);
  assign y = RstAddr[i];
endmodule
module dut #(parameter logic [33:0] RstAddr [p::MAXR] = p::AddrRst)
  (input logic [1:0] i, output logic [33:0] y);
  csr #(.NR(4), .RstAddr(RstAddr)) c(.i(i), .y(y));
endmodule

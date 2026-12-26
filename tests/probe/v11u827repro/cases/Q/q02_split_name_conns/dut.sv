`define NAME u_x
`define CONNS .a(x), .b(e), .y(y)
module dut(input logic x, input logic e, output logic y);
  sub `NAME (`CONNS);
endmodule
module sub #(parameter int W = 1) (input logic [W-1:0] a, input logic b, output logic [W-1:0] y);
  assign y = b ? a : ~a;
endmodule

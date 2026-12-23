package p;
  parameter logic [7:0] K = 8'h1;
endpackage
module dut import p::*; (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    wire [7:0] w = a ^ p::K ^ K;
    assign o = w;
  end
endmodule

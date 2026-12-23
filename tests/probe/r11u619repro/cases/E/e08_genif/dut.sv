package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; (input logic [9:0] a, output logic [9:0] o);
  if (W - 1 > 3) begin : g
    assign o = a;
  end else begin : h
    assign o = '0;
  end
endmodule

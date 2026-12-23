package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; (input logic [9:0] a, output logic [9:0] o);
  for (genvar i = 0; i < W - 1; i++) begin : g
    assign o[i] = a[i];
  end
  assign o[9] = 1'b0;
endmodule

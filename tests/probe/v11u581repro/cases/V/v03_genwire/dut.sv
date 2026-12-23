package p;
  parameter int W = 8;
endpackage
typedef logic [p::W-1:0] word_t;
module dut(input logic [7:0] a, output logic [7:0] b);
  if (1) begin : g
    wire word_t w;
    assign w = a;
  end
  assign b = g.w;
endmodule

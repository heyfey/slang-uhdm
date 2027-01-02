module m(input CLK, input [1:0] SI, output [3:0] o);
  localparam D = $clog2(4);
  reg [3:0] r;
  always @(posedge CLK) r <= D;
  assign o = r;
endmodule
module top(input CLK, input [1:0] SI, output [3:0] o);
  m u(.CLK(CLK), .SI(SI), .o(o));
endmodule

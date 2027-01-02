module m(input CLK, input [1:0] SI, output [3:0] o);
  parameter W = 1;
  localparam int D = 2**W;
  reg [3:0] r;
  for (genvar k = 0; k < 3; k++) begin : g
    always @(posedge CLK) r[k] <= D;
  end
  assign o = r;
endmodule
module top(input CLK, input [1:0] SI, output [3:0] o);
  m u(.CLK(CLK), .SI(SI), .o(o));
endmodule

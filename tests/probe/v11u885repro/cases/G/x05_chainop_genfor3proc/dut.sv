module m(input CLK, input [1:0] SI, output [3:0] o);
  localparam E = 2;
  localparam D = E + 1;
  reg [3:0] r;
  for (genvar k = 0; k < 3; k++) begin : g
    always @(posedge CLK) r[k] <= D;
  end
  assign o = r;
endmodule
module top(input CLK, input [1:0] SI, output [3:0] o);
  m u(.CLK(CLK), .SI(SI), .o(o));
endmodule

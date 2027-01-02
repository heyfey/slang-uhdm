package pk;
  parameter Q = 2**1;
endpackage
module m(input CLK, input [1:0] SI, output [3:0] o);
  localparam D = pk::Q;
  reg [3:0] r;
  if (1) begin : g
    sub u(.a(D), .y(o));
  end
endmodule
module top(input CLK, input [1:0] SI, output [3:0] o);
  m u(.CLK(CLK), .SI(SI), .o(o));
endmodule
module sub(input [3:0] a, output [3:0] y);
  assign y = a;
endmodule

module m(input CLK, input [1:0] SI, output [3:0] o);
  parameter D = 2;
  reg [3:0] r;
  if (1) begin : g
    sub u(.a(D), .y(o));
  end
endmodule
module top(input CLK, input [1:0] SI, output [3:0] o);
  m #(.D(1 + 2)) u(.CLK(CLK), .SI(SI), .o(o));
endmodule
module sub(input [3:0] a, output [3:0] y);
  assign y = a;
endmodule

module d(output logic [1:0] o);
  assign o = 2'b01;
endmodule
module top(input logic [1:0] a, input logic b, output logic o);
  logic [1:0] x;
  logic u;
  d i(.o(x));
  if (1) begin : g
    assign u = (|x) & b;
  end
  assign o = u;
endmodule

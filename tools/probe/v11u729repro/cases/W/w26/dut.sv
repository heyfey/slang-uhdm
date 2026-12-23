module leaf(input logic [31:0] x, output logic [31:0] y); assign y = x; endmodule
module core #(parameter int N = 2, parameter int unsigned P [N-1:0][0:1] = '{default: {32'b0, 32'b0}}) (input logic s, output logic [31:0] o);
  logic [31:0] y;
  leaf c(.x(P[0][1]), .y(y));
  assign o = y + P[1][0];
endmodule
module top(input logic s, output logic [31:0] o);
  core #(.N(2), .P('{'{5, 1}, '{9, 2}})) v(.s, .o);
endmodule

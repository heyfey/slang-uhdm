module core #(parameter int N = 2, parameter int unsigned P [N-1:0][0:1] = '{default: {32'b0, 32'b0}}) (input logic s, output logic [31:0] o);
  if (N > 1) begin : g
    localparam int unsigned Q = P[0][1];
  end
  assign o = P[1][0] + g.Q;
endmodule
module top(input logic s, output logic [31:0] o);
  core #(.N(2), .P('{'{5, 1}, '{9, 2}})) v(.s, .o);
endmodule

module core #(parameter int N = 2) (output logic [31:0] o);
  localparam int unsigned P [N-1:0][0:1] = '{default: {32'b0, 32'b0}};
  assign o = P[0][1];
endmodule
module top(output logic [31:0] o);
  core #(.N(2)) u(.o);
endmodule

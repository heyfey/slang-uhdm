module core #(parameter int N = 2, parameter int unsigned P [N-1:0][0:1] = '{default: {32'b0, 32'b0}}) (output logic [31:0] o);
  assign o = P[0][1];
endmodule
module top(output logic [31:0] o);
  core #(.N(2)) u(.o);
  core #(.N(2), .P('{'{5, 1}, '{9, 2}})) v();
endmodule

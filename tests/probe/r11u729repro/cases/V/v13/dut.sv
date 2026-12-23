module core #(parameter int N = 2, parameter int unsigned P [N-1:0] = '{default: 0}) (output logic [31:0] o);
  assign o = P[0];
endmodule
module top(output logic [31:0] o);
  core #(.N(2)) u(.o);
  core #(.N(2)) v();
  core #(.N(2)) w();
endmodule

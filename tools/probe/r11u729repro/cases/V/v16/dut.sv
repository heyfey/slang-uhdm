module core #(parameter int N = 2, parameter logic [31:0] P [N] = '{default: 0}) (output logic [31:0] o);
  assign o = P[0];
endmodule
module top(output logic [31:0] o);
  core #(.N(2)) u(.o);
endmodule

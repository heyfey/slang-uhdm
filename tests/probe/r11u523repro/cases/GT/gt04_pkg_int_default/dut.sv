package p;
  localparam int unsigned D = 5;
endpackage
module top(output logic [63:0] o);
  int unsigned vec [2];
  always_comb vec = '{default: p::D};
  assign o = {vec[1], vec[0]};
endmodule

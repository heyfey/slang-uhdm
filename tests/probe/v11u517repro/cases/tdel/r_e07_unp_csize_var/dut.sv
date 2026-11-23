module m #(parameter int W = 2) (output logic [7:0] o);
  typedef int unsigned s_t [W];
  s_t v;
  always_comb v = '{default: 1}; assign o = 8'(v[0]);
endmodule
module top (output logic [7:0] o);
  m #(.W(4)) u (.o(o));
endmodule

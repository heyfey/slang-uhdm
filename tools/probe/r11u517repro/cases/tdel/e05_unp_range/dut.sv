module m #(parameter int W = 2) (output logic [7:0] o);
  typedef logic [W-1:0] s_t [2];
  s_t v;
  assign v = '{default: 1}; assign o = 8'(v[0]);
endmodule
module top (output logic [7:0] o);
  m #(.W(4)) u (.o(o));
endmodule

module m #(parameter int W = 2) (output logic [7:0] o);
  typedef int s_t [W];
  s_t v;
  assign v[0] = 1;
  assign v[1] = 2;
  assign o = 8'(v[0]);
endmodule
module top (output logic [7:0] o);
  m #(.W(4)) u (.o(o));
endmodule

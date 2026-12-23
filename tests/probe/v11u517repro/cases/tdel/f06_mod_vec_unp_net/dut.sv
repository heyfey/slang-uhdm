module m #(parameter int W = 2) (output logic [7:0] o);
  typedef logic [W-1:0] s_t;
  s_t v [2];
  always_comb begin v[0] = '1; v[1] = '0; end
  assign o = 8'(v[0]);
endmodule
module top (output logic [7:0] o);
  m #(.W(4)) u (.o(o));
endmodule

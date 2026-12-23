`default_nettype wand
module sub(input a, input b, output c);
endmodule
module m_wand(input p, output r);
  sub u(.a(p), .b(i_wand), .c(o_wand));
  assign l_wand = p;
  and g(g_wand, p, i_wand);
  if (1) begin : g0
    sub v(.a(p), .b(gi_wand), .c(go_wand));
  end
endmodule
`default_nettype tri0
module m_tri0(input p, output r);
  sub u(.a(p), .b(i_tri0), .c(o_tri0));
  assign l_tri0 = p;
endmodule
`default_nettype wire
module m_wire(input p, output r);
  sub u(.a(p), .b(i_wire), .c(o_wire));
endmodule
`default_nettype uwire
module top(input p, output r);
  m_wand a(.p(p), .r(ra));
  m_tri0 b(.p(p), .r(rb));
  m_wire c(.p(p), .r(rc));
  assign r = ra;
endmodule
`default_nettype wire

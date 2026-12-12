package base_pkg;
  typedef logic [3:0] nib_t;
  function automatic nib_t inc(nib_t x); return x + 4'd1; endfunction
  function automatic logic [3:0] plain(logic [3:0] x); return x + 4'd2; endfunction
endpackage
package other_pkg;
  typedef logic [3:0] w_t;
  function automatic w_t dec(w_t x); return x - 4'd1; endfunction
endpackage
package top_pkg;
  import base_pkg::*;
  export base_pkg::nib_t;
  export base_pkg::inc;
  export base_pkg::plain;
  import other_pkg::dec;
  export other_pkg::dec;
endpackage
module m_wild import top_pkg::*; (input nib_t a, output nib_t y0, y1, y2);
  assign y0 = inc(a);
  assign y1 = plain(a);
  assign y2 = dec(a);
endmodule
module m_qual (input top_pkg::nib_t a, output top_pkg::nib_t y0, y1, y2);
  assign y0 = top_pkg::inc(a);
  assign y1 = base_pkg::inc(a);
  assign y2 = top_pkg::dec(a);
endmodule
module m_expl import top_pkg::inc; (input logic [3:0] a, output logic [3:0] y0, y1);
  import top_pkg::nib_t;
  nib_t t;
  assign t = a;
  assign y0 = inc(t);
  assign y1 = inc(a);
endmodule
module m_home import base_pkg::*; (input nib_t a, output nib_t y0);
  assign y0 = inc(a);
endmodule
module top(input logic [3:0] a, output logic [3:0] o [8]);
  m_wild u0(a, o[0], o[1], o[2]);
  m_qual u1(a, o[3], o[4], o[5]);
  m_expl u2(a, o[6], o[7]);
  logic [3:0] h;
  m_home u3(a, h);
endmodule

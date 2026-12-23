package t;
  typedef enum logic [3:0] { A = 4'h6, B = 4'h9 } e_t;
endpackage
package q;
  parameter t::e_t QB = t::B;
endpackage
package p;
  import t::*;
  function automatic e_t f(e_t a, e_t b, e_t c);
    logic [3:0] a_in, b_in, c_in, out;
    a_in = a;
    b_in = b;
    c_in = c;
    for (int k = 0; k < 4; k++) begin
      if (c_in[k]) out[k] = a_in[k] || b_in[k];
      else out[k] = a_in[k] && b_in[k];
    end
    return e_t'(out);
  endfunction
  function automatic e_t g(e_t a, e_t b);
    return f(a, b, q::QB);
  endfunction
endpackage
module dut (input t::e_t x, output t::e_t o);
  assign o = x;
endmodule

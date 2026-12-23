package p;
  typedef enum logic [3:0] { A = 4'h6, B = 4'h9 } e_t;
  function automatic e_t f(e_t a, e_t b, e_t c);
    return (c == A) ? a : b;
  endfunction
  function automatic e_t g(e_t a, e_t b);
    return f(a, b, A);
  endfunction
endpackage
module dut (input p::e_t x, input p::e_t y, output p::e_t o);
  assign o = p::g(x, y);
endmodule

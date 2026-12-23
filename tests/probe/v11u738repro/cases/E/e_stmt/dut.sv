package p;
  typedef enum logic [3:0] { A = 4'h6, B = 4'h9 } e_t;
  parameter e_t PB = B;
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
    e_t r;
    r = f(a, b, A);
    return r;
  endfunction
endpackage
module dut (input p::e_t x, output p::e_t o);
  assign o = x;
endmodule

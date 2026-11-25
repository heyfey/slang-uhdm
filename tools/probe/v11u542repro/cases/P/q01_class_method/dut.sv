package sp;
  typedef enum logic [3:0] { A = 4'd8, B = 4'd2, C } e_t;
endpackage
package kp;
  class ck;
    function automatic logic [3:0] g(sp::e_t s);
      if (s == sp::A) return 4'h1;
      return sp::C;
    endfunction
  endclass
  function automatic logic [3:0] f(sp::e_t s);
    ck c;
    c = new();
    return c.g(s);
  endfunction
endpackage
module dut (input sp::e_t s, output logic [3:0] o);
  always_comb o = kp::f(s);
endmodule

package sp;
  typedef enum bit [7:0] { A = 8'b1010_0101, B = 8'hff } e_t;
endpackage
package kp;
  function automatic logic [7:0] f(sp::e_t s);
    if (s == sp::A) return sp::B;
    return sp::A;
  endfunction
endpackage
module dut (input sp::e_t s, output logic [7:0] o);
  always_comb o = kp::f(s);
endmodule

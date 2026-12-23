// rank 15 face A: a package function's local variable of a package typedef, assigned a literal.
package p;
  typedef logic [31:0] w_t;
  function automatic w_t f(input w_t a);
    automatic w_t s;
    s = 32'h11111111;
    f = s ^ a;
  endfunction
endpackage
module dut import p::*; (input logic [31:0] a, output logic [31:0] o);
  assign o = f(a);
endmodule

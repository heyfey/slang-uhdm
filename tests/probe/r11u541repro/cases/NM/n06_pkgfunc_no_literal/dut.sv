// rank 15 face A control: the local is assigned a variable, not a literal.
package p;
  typedef logic [31:0] w_t;
  function automatic w_t f(input w_t a);
    automatic w_t s;
    s = a;
    f = s;
  endfunction
endpackage
module dut import p::*; (input logic [31:0] a, output logic [31:0] o);
  assign o = f(a);
endmodule

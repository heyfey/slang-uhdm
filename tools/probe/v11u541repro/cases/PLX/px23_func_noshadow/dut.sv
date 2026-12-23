package a;
  typedef struct packed { logic [3:0] x; logic [3:0] y; } t9;
endpackage
package b;
  import a::*;
  typedef logic [5:0] t;
  function automatic t inc(t v);
    return v + 6'd1;
  endfunction
endpackage
module dut import b::*; #(parameter t P = 6'd5) (input t i, output t o, output logic [5:0] o2);
  assign o = inc(i) ^ P;
  assign o2 = t'(i + 1);
endmodule

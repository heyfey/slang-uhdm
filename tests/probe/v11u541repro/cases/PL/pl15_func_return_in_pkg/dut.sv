package a;
  typedef struct packed { logic [3:0] x; logic [3:0] y; } t;
endpackage
package b;
  import a::*;
  typedef logic [7:0] t;
  function automatic t swap(input t v);
    return {v[3:0], v[7:4]};
  endfunction
endpackage
module dut (input logic [7:0] i, output logic [7:0] o);
  assign o = b::swap(i);
endmodule

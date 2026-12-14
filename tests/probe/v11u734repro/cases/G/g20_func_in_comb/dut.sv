package p;
  typedef logic [3:0] nib_t;
  parameter nib_t On = 4'h5;
endpackage
module dut import p::*; (input logic [3:0] x, output logic a);
  function automatic logic f(logic [3:0] y);
    return (y == On);
  endfunction
  always_comb a = f(x);
endmodule

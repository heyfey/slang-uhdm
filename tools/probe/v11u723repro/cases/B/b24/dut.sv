package u;
  function automatic integer f(integer v);
    return $clog2(v);
  endfunction
endpackage
package p;
  parameter int W = u::f(21);
  parameter int M = -W+12;
  typedef logic [M:1] t;
endpackage
module dut import p::*; (input t x, output t y);
  assign y = x;
endmodule

package u;
  function automatic integer f(integer v);
    return $clog2(v);
  endfunction
endpackage
package p;
  parameter int W = u::f(21);
  parameter int N = 32/W;
  typedef enum logic [W-1:0] {A = 0, B = 20} e;
  typedef e [N-1:0] t;
endpackage
module dut import p::*; (input t x, output t y);
  assign y = x;
endmodule

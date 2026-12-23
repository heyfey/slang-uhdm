package u;
  function automatic integer f(integer v);
    return $clog2(v);
  endfunction
endpackage
package p;
  parameter int W = u::f(21);
  parameter int N = 32/W;
  typedef enum logic [4:0] {A = 0, B = 20} e;
  typedef e [N-1:0] t;
endpackage
module sub import p::*; (input t x, output t y);
  assign y = x;
endmodule
module dut import p::*; (input t x, output t y, output t z);
  sub s1 (.x(x), .y(y));
  sub s2 (.x(x), .y(z));
endmodule

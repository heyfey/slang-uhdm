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
module dut import p::*; (input t x, output t y [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    t v;
    assign v = x;
    assign y[i] = v;
  end
endmodule

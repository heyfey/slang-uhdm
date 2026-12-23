package p;
  function automatic int f(int v);
    return v - 16;
  endfunction
  parameter int W = f(21);
  parameter int N = 32/W;
  typedef enum logic [4:0] {A = 0, B = 20} e;
  typedef e [N-1:0] t;
endpackage
module dut import p::*; (input t x, output t y);
  assign y = x;
endmodule

// package function local: a packed array of an enum typedef bounded by a package parameter
package p;
  parameter int N = 4;
  typedef enum logic [1:0] { A, B, C } e_t;
  function automatic e_t [N-1:0] f(input logic [7:0] x);
    e_t [N-1:0] acc;
    acc = '0;
    acc[1] = B;
    return acc;
  endfunction
endpackage
module dut import p::*; (input logic [7:0] x, output e_t [N-1:0] y);
  assign y = f(x);
endmodule

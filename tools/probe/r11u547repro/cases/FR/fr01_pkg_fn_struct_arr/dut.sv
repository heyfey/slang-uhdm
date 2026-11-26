// package function local: a packed array of a struct typedef bounded by a package parameter
package p;
  parameter int N = 4;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  function automatic s_t [N-1:0] f(input logic [7:0] x);
    s_t [N-1:0] acc;
    acc = '0;
    acc[1].a = x[3:0];
    return acc;
  endfunction
endpackage
module dut import p::*; (input logic [7:0] x, output s_t [N-1:0] y);
  assign y = f(x);
endmodule

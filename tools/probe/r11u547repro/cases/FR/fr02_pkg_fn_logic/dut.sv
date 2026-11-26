// package function local: a logic vector bounded by a package parameter
package p;
  parameter int N = 4;
  function automatic logic [N-1:0] f(input logic [7:0] x);
    logic [N-1:0] acc;
    acc = x[N-1:0];
    return acc;
  endfunction
endpackage
module dut import p::*; (input logic [7:0] x, output logic [N-1:0] y);
  assign y = f(x);
endmodule

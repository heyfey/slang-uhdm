// package function local: a 2-D logic packed array bounded by a package parameter
package p;
  parameter int N = 4;
  function automatic logic [N-1:0][1:0] f(input logic [7:0] x);
    logic [N-1:0][1:0] acc;
    acc = x;
    return acc;
  endfunction
endpackage
module dut import p::*; (input logic [7:0] x, output logic [7:0] y);
  assign y = f(x);
endmodule

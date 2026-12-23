package p;
  parameter int D = 32;
  function automatic logic [$clog2(D):0] f(input logic [$clog2(D):0] x);
    logic [$clog2(D):0] t;
    t = x;
    return t;
  endfunction
endpackage
module dut (input logic [5:0] a, output logic [5:0] b);
  assign b = p::f(a);
endmodule

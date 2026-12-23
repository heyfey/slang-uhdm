package p;
  parameter int W = 8;
endpackage
typedef logic [p::W-1:0] word_t;
module dut(input logic [7:0] a, output logic [7:0] b);
  function automatic logic [7:0] g(input logic [7:0] x);
    word_t t;
    t = x;
    return t;
  endfunction
  assign b = g(a);
endmodule

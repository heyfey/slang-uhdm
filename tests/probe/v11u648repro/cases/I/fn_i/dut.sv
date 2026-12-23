package p;
  typedef enum logic [1:0] {A, B} e;
endpackage
module dut import p::*; #(parameter int N = 4) (input logic [15:0] b, output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] x);
    e [N+1:0] a;
    a = x;
    return a;
  endfunction
  assign o = f(b);
endmodule

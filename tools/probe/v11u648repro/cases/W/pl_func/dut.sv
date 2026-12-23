package p;
  typedef logic [1:0] t;
  parameter int PW = 3;
endpackage
module dut #(parameter int N = 3) (input logic [7:0] a, output logic [7:0] b);
  function automatic logic [7:0] f(input logic [7:0] x);
    p::t [N-1:0] v;
    v = x;
    return v;
  endfunction
  assign b = f(a);
endmodule

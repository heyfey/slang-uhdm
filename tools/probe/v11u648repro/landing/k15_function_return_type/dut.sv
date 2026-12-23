package p;
  typedef logic [1:0] t;
  typedef enum logic [1:0] {A, B} e;
endpackage
module dut #(parameter int N = 4) (
  input logic [7:0] a,
  output logic [7:0] b);
  function automatic p::t [3:0] f(input logic [7:0] i);
    return i;
  endfunction
  assign b = f(a);
endmodule

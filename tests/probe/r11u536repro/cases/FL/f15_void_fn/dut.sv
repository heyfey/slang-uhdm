module top(input logic [3:0] a, output logic [3:0] y);
  function automatic void f(input logic [3:0] x, output logic [3:0] z);
    localparam int A = 3;
    z = x + A;
  endfunction
  always_comb f(a, y);
endmodule

package pk;
  parameter int A = 3;
  parameter int B = 5;
  localparam int L = 7;
  function automatic int f(input int x); return x + 1; endfunction
endpackage
module top(input logic [$clog2(pk::B + 1)-1:0] a, output logic [7:0] o);
  assign o = a;
endmodule

package pk;
  parameter int A = 3;
  parameter int B = 5;
  localparam int L = 7;
  function automatic int f(input int x); return x + 1; endfunction
endpackage
module top(output logic [7:0] o);
  function automatic int g(input int x); return x * 2; endfunction
  localparam int P = g(pk::A);
  assign o = P;
endmodule

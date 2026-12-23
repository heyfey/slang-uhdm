package pk;
  parameter int A = 3;
  parameter int B = 5;
  localparam int L = 7;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  function automatic int f(input int x); return x + 1; endfunction
endpackage
module top(output logic [7:0] o);
  function automatic int g(input int x, input int y); return x + y; endfunction
  localparam int P = g(1, pk::A + 1);
  assign o = P;
endmodule

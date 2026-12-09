package pk;
  parameter int A = 3;
  parameter int B = 5;
  localparam int L = 7;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  function automatic int f(input int x); return x + 1; endfunction
endpackage
module top(output logic [7:0] o);
  localparam int P = 0 ? 4 : (0 ? 2 : pk::A);
  assign o = P;
endmodule

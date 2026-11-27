// a function local and return of a packed array of an enum, ranged by a module parameter
module dut #(parameter int N = 4) (input logic [N-1:0][1:0] a, output logic [N-1:0][1:0] o);
  typedef enum logic [1:0] { E0 = 2'd0, E1 = 2'd1 } e_t;
  function automatic e_t [N-1:0] f(e_t [N-1:0] in);
    e_t [N-1:0] r;
    for (int i = 0; i < N; i++) r[i] = in[N-1-i];
    return r;
  endfunction
  e_t [N-1:0] t;
  assign t = a;
  assign o = f(t);
endmodule

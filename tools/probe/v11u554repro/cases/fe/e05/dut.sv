// a struct packed array in a function (not an enum)
module dut #(parameter int N = 4) (input logic [N-1:0][3:0] a, output logic [N-1:0][3:0] o);
  typedef struct packed { logic [1:0] x; logic [1:0] y; } s_t;
  function automatic s_t [N-1:0] f(s_t [N-1:0] in);
    s_t [N-1:0] r;
    for (int i = 0; i < N; i++) r[i] = in[N-1-i];
    return r;
  endfunction
  assign o = f(a);
endmodule

// a function local and return of a packed array of logic rows, ranged by a module parameter
module dut #(parameter int N = 4) (input logic [N-1:0][1:0] a, output logic [N-1:0][1:0] o);
  function automatic logic [N-1:0][1:0] f(logic [N-1:0][1:0] in);
    logic [N-1:0][1:0] r;
    for (int i = 0; i < N; i++) r[i] = in[N-1-i];
    return r;
  endfunction
  assign o = f(a);
endmodule

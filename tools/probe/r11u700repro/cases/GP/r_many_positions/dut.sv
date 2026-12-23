module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  if (1) begin : g
    localparam int N = W / 4;
    function automatic logic [W-1:0] f(logic [W-1:0] x);
      logic [W-1:0] r;
      r = N;
      r[N] = x[N-1];
      if (x[0] == N) r[0] = 1'b1;
      for (int k = 0; k < N; k++) r[k] = x[(k + N) % N];
      return r;
    endfunction
    assign o = f(i);
  end
endmodule

package pk;
  localparam int PK = 2;
endpackage
module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o, output logic [W-1:0] q [3]);
  typedef logic [W-1:0] w_t;
  localparam int ML = W / 2;
  if (W > 4) begin : g
    localparam int N = W / 4;
    localparam int M = N + 1;
    function automatic w_t f(w_t x);
      w_t r;
      r = (x << N) | (x >> M);
      return r ^ w_t'(ML) ^ w_t'(pk::PK) ^ w_t'(W);
    endfunction
    task automatic t(input w_t x, output w_t y);
      y = x + N;
    endtask
    w_t tv;
    always_comb t(i, tv);
    assign o = f(i) ^ tv;
    if (N > 1) begin : inner
      localparam int K = N * 2;
      function automatic w_t h(w_t x);
        return x + K + N;
      endfunction
    end
  end
  for (genvar k = 0; k < 3; k++) begin : lp
    localparam int S = k + 1;
    function automatic w_t sh(w_t x);
      return (x << k) + S;
    endfunction
    assign q[k] = sh(i);
  end
endmodule

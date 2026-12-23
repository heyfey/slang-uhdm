module dut #(parameter int N = 2, parameter int K = 1) (input logic [3:0] x, output logic [3:0] y);
  for (genvar i = 0; i < N; i++) begin : g
    logic [3:0] r;
    assign r = x ^ i;
  end
  function automatic logic [3:0] f(logic [3:0] a); return a; endfunction
  assign y = ~f(g[K].r);
endmodule

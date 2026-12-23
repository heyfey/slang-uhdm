module mid #(parameter int N = 2) (input logic [3:0] x, output logic [3:0] y);
  function automatic logic [3:0] f(input logic [3:0] a); return ~a; endfunction
  for (genvar i = 0; i < N; i++) begin : g
    logic [3:0] r;
    assign r = x ^ i;
  end
  assign y = f(g[N-1].r);
endmodule
module dut;
  mid u ();
  mid w ();
endmodule

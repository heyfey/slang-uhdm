module sub #(parameter int N = 2) (input logic [3:0] x, output logic [3:0] y);
  for (genvar i = 0; i < N; i++) begin : g
    logic [3:0] r;
    assign r = x ^ i;
  end
  assign y = ~g[N-1].r;
endmodule
module mid (input logic [3:0] x, output logic [3:0] y);
  sub #(.N(3)) u (.x(x), .y(y));
endmodule
module dut;
  mid u ();
  mid w ();
endmodule

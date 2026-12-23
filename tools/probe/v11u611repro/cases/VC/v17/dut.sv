interface bi;
  logic [3:0] v;
endinterface
module dut #(parameter int N = 2, parameter int K = 1) (input logic [3:0] x, output logic [3:0] y);
  for (genvar i = 0; i < N; i++) begin : g
    logic [3:0] r;
    assign r = x ^ i;
  end
  bi b[2]();
  assign b[0].v = ~g[K].r;
  assign b[1].v = x;
  assign y = b[1].v;
endmodule

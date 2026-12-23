interface bi;
  logic [3:0] v;
endinterface
module dut #(parameter int N = 2, parameter int K = 1) (input logic [3:0] x, output logic [3:0] y);
  bi b[2][2]();
  for (genvar i = 0; i < 2; i++) begin : gi
    for (genvar j = 0; j < 2; j++) begin : gj
      assign b[i][j].v = x ^ (i + j);
    end
  end
  assign y = ~b[K][N-1].v;
endmodule

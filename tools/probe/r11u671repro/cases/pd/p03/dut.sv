module arb #(parameter int N = 4, parameter int DW = 8)
  (input logic [N-1:0] req_i, input logic [DW-1:0] data_i [N], output logic [DW-1:0] data_o);
  always_comb begin
    data_o = '0;
    for (int i = 0; i < N; i++) if (req_i[i]) data_o = data_i[i];
  end
endmodule
module dut (input logic [3:0] a, output logic [7:0] o0);
  arb u0 (.req_i(a), .data_i('{default: 8'h01}), .data_o(o0));
endmodule

typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut #(parameter int N = 2) (output logic [7:0] o [N]);
  for (genvar g = 0; g < N; g++) begin : gb
    assign o[g] = l2_t'{a: 4'(g), default: '0};
  end
endmodule

typedef struct packed signed { logic [3:0] a; logic [3:0] b; } ss_t;
module dut (output logic signed [7:0] o);
  always_comb o = ss_t'{a: 4'd1, b: 4'd2};
endmodule

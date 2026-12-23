typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (output logic [3:0] p, output logic [3:0] q);
  always_comb {p, q} = l2_t'{a: 4'd1, b: 4'd2};
endmodule

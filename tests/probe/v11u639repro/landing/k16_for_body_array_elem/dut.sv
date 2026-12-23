typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (output l2_t [1:0] o);
  always_comb begin
    for (int i = 0; i < 2; i++) o[i] = l2_t'{a: 4'd1, b: 4'd2};
  end
endmodule

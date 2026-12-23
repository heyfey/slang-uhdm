typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (input logic s, output l2_t o);
  always_comb begin
    if (s) o = l2_t'{a: 4'd1, b: 4'd2};
    else o = l2_t'{a: 4'd3, b: 4'd4};
  end
endmodule

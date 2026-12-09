typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (input logic [3:0] i, output l2_t o);
  always_comb begin
    if (i == 0) o = l2_t'{b: i, a: 4'd3};
    else o = '0;
  end
endmodule

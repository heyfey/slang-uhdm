typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (input logic clk, output l2_t o);
  task automatic set(output l2_t t);
    t = l2_t'{a: 4'd3, default: '0};
  endtask
  always_ff @(posedge clk) set(o);
endmodule

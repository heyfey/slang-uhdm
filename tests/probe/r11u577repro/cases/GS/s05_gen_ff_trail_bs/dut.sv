// s01 with a nonblocking assignment in an always_ff block.
module dut(input logic clk, input logic [7:0] a, output logic [15:0] q);
  typedef struct packed { logic [1:0][7:0] e; } o_t;
  typedef struct packed { o_t [1:0] ops; } l_t;
  if (1) begin : g1
    l_t l;
    always_ff @(posedge clk) l.ops[1].e[1] <= a;
    assign q = l.ops[1];
  end
endmodule

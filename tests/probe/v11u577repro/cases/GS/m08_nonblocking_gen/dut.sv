module dut(input logic clk, input logic [7:0] a, output logic [31:0] q);
  typedef struct packed { logic [1:0][7:0] e; } o_t;
  typedef struct packed { o_t [1:0] ops; } l_t;
  for (genvar i = 0; i < 2; i++) begin : g
    l_t l;
    always_ff @(posedge clk) l.ops[i].e[1] <= a;
    if (i == 0) begin : o
      assign q = l;
    end
  end
endmodule

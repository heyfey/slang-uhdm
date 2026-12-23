module dut(input clk, input [1:0] a, input [3:0] d, output logic [3:0] q);
  typedef struct packed { logic [1:0] x; logic [1:0] y; } s_t;
  (* keep *) s_t m [4];
  always_ff @(posedge clk) begin m[a] <= d; q <= m[a]; end
endmodule

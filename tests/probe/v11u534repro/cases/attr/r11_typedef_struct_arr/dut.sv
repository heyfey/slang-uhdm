module dut(input clk, input [1:0] a, input [7:0] d, output logic [7:0] q);
  typedef struct packed { logic [7:0] v; } e_t;
  (* keep *) e_t m [4];
  always_ff @(posedge clk) begin m[a].v <= d; q <= m[a].v; end
endmodule

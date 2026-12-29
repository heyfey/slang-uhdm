module top(input logic clk, input logic [2:0] addr, input logic [7:0] data, output logic [7:0] q);
  typedef struct packed { logic [3:0] f; logic [3:0] g; } s_t;
  for (genvar i = 0; i < 3; i = i + 1) begin : gen
    s_t s;
  end
  always_ff @(posedge clk)
    gen[1].s.f <= data[3:0];
endmodule

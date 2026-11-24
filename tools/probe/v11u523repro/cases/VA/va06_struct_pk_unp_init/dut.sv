typedef struct packed { logic [1:0] a; logic b; } s3_t;
module top(input logic clk, input logic [2:0] d, output logic [5:0] o);
  s3_t [1:0] mem [2] = '{default: '0};
  always_ff @(posedge clk) mem[d[0]][d[1]] <= d;
  assign o = mem[1];
endmodule

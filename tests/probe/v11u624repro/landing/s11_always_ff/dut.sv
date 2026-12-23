module top(input logic clk, input logic [1:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] u; logic [1:0] v; } q_t;
  localparam q_t QV = '{u: 2'b01, v: 2'b10};
  q_t arr [4];
  always_ff @(posedge clk) arr <= '{default: QV};
  assign o = arr[i];
endmodule

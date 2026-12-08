typedef struct packed { int unsigned depth; logic [3:0] wd; } geo_t;
interface fifo_if #(parameter geo_t G = '{depth: 3, wd: 4'd2});
  logic [7:0] slots [0:G.depth];
  int unsigned d;
  always_comb d = G.depth;
endinterface
module top(output logic [7:0] q);
  fifo_if f();
  assign q = f.slots[0];
endmodule

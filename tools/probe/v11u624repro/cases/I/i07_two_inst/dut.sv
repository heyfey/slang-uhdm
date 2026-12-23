typedef struct packed { int unsigned depth; logic [3:0] wd; } geo_t;
interface fifo_if #(parameter geo_t G = '{depth: 3, wd: 4'd2});
  logic [7:0] slots [0:G.depth];
endinterface
module top(output logic [7:0] q, output logic [7:0] r);
  fifo_if f();
  fifo_if #(.G('{depth: 1, wd: 4'd1})) h();
  assign q = f.slots[0];
  assign r = h.slots[0];
endmodule

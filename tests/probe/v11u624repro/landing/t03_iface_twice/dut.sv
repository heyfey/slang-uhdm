typedef struct packed { int unsigned depth; logic [3:0] wd; } hgeo_t;
interface q_if #(parameter hgeo_t H = '{depth: 3, wd: 4'd2});
  logic [7:0] cells [0:H.depth];
endinterface
module top(output logic [7:0] q, output logic [7:0] q2);
  q_if f();
  q_if g();
  assign q = f.cells[0];
  assign q2 = g.cells[1];
endmodule

typedef struct packed { int unsigned depth; logic [3:0] wd; } hgeo_t;
interface q_if #(parameter hgeo_t H = '{depth: 3, wd: 4'd2});
  logic [7:0] cells [0:H.depth-1];
endinterface
module top(output logic [7:0] q);
  q_if f();
  assign q = f.cells[0];
endmodule

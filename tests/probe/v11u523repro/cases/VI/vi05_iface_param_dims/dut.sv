typedef struct packed { logic [1:0] a; logic b; } s3_t;
interface p_if #(parameter int N = 2);
  s3_t [N-1:0] x;
endinterface
module top(input logic [2:0] d, output logic [8:0] o);
  p_if #(.N(3)) f();
  assign f.x = {d, ~d, d};
  assign o = f.x;
endmodule

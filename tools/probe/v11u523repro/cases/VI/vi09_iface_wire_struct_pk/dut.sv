typedef struct packed { logic [1:0] a; logic b; } s3_t;
interface w_if;
  wire s3_t [1:0] x;
  var s3_t [1:0] y;
endinterface
module top(input logic [2:0] d, output logic [11:0] o);
  w_if f();
  assign f.x = {d, ~d};
  assign f.y = {~d, d};
  assign o = {f.x, f.y};
endmodule

package p;
  parameter bit B = 1'b0;
  parameter bit [2:0] G = 3'd3;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
  parameter pa_t IP = '{sel: 2'd0, addr: {B, G}};
endpackage
module sub import p::*; (output logic q);
  assign q = 1'b0;
endmodule
module dut (output logic q, r);
  sub u0 (.q);
  sub u1 (.q(r));
endmodule

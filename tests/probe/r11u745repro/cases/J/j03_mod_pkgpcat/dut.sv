package p;
  parameter bit B = 1'b0;
  parameter bit [2:0] G = 3'd3;
endpackage
module sub import p::*; (output logic q);
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
  localparam pa_t IP = '{sel: 2'd0, addr: {B, G}};
  assign q = 1'b0;
endmodule
module dut (output logic q);
  sub u0 (.q);
endmodule

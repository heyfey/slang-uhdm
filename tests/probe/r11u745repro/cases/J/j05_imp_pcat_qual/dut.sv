package p;
  parameter bit B = 1'b0;
  parameter bit [2:0] G = 3'd3;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
  parameter pa_t IP = '{sel: 2'd0, addr: {B, G}};
endpackage
module sub (output logic q);
  localparam p::pa_t X = p::IP;
  assign q = 1'b0;
endmodule
module dut (output logic q);
  sub u0 (.q);
endmodule

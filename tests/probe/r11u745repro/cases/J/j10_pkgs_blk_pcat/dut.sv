package p;
  parameter bit [1:0] S = 2'd0;
  parameter bit B = 1'b0;
  parameter bit [2:0] G = 3'd3;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
  parameter pa_t IP = '{sel: S, addr: {B, G}};
endpackage
module sub import p::*; (output logic q);
  if (1) begin : g
    if (IP == 6'd3) begin : hit assign q = 1; end else begin : miss assign q = 0; end
  end
endmodule
module dut (output logic q);
  sub u0 (.q);
endmodule

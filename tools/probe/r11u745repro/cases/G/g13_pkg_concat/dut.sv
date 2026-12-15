package p;
  parameter bit [1:0] S = 2'd0;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
  parameter pa_t PA [2] = '{'{sel: S, addr: {1'b0, 3'd1}}, '{sel: S, addr: {1'b0, 3'd3}}};
endpackage
module sub import p::*; (output logic q);
  if (1) begin : g
    if (PA[1] == 6'd3) begin : hit assign q = 1; end else begin : miss assign q = 0; end
  end
endmodule
module dut (output logic q);
  sub u0 (.q);
endmodule

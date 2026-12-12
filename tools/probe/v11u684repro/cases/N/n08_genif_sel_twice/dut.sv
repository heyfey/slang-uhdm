package p;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } t;
  parameter bit [1:0] S = 0;
  parameter bit [3:0] A = 4'd3;
  parameter t R = '{sel: S, addr: A};
endpackage
module dut import p::*; (input logic [5:0] i, output logic o, output logic q);
  if (R.sel == 2'd0) begin : g
    assign o = 1'b1;
  end
  if (R.sel != 2'd1) begin : h
    assign q = 1'b1;
  end
endmodule

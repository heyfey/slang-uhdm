package p;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } t;
  parameter bit [1:0] S = 0;
  parameter bit [3:0] A = 4'd3;
  parameter t R = '{sel: S, addr: A};
endpackage
module dut import p::*; (input logic [5:0] i, output logic o);
  localparam t LP = '{sel: 2'd0, addr: 4'd3};
  if (R == LP) begin : g
    assign o = 1'b1;
  end
endmodule

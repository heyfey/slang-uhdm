package p;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } t;
  parameter bit [1:0] S = 0;
  parameter bit [3:0] A = 4'd3;
  parameter t R = '{sel: S, addr: A};
endpackage
module dut import p::*; (input logic [5:0] i, output logic [1:0] o);
  for (genvar k = 0; k < 2; k++) begin : f
    case (R + 6'd0)
      6'd3: begin : g assign o[k] = 1'b1; end
      default: begin : h assign o[k] = 1'b0; end
    endcase
  end
endmodule

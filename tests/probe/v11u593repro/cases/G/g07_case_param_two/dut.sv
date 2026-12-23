program prg #(parameter int M = 0) (input logic [3:0] i, output logic [3:0] o);
  case (M)
    0: begin : c0 assign o = i; end
    1: begin : c1 assign o = ~i; end
    default: begin : cd assign o = '0; end
  endcase
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg #(.M(0)) u1 (.i(x), .o(y));
  prg #(.M(1)) u2 (.i(x), .o(z));
endmodule

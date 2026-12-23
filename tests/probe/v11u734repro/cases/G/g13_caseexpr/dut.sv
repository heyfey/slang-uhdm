package p;
  typedef logic [3:0] nib_t;
  parameter nib_t On = 4'h5;
endpackage
module dut import p::*; (input logic [3:0] x, output logic a);
  always_comb begin
    case (x == On)
      1'b1: a = 1'b1;
      default: a = 1'b0;
    endcase
  end
endmodule

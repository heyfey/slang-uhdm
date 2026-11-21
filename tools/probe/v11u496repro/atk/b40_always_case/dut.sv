package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b11};
  parameter logic [3:0] Y = {2'b10, C0};
endpackage
module dut (input logic [3:0] i, output logic [1:0] o);
  import p1::*;
  always_comb begin
    case (i)
      X: o = 2'd1;
      p1::Y: o = 2'd2;
      default: o = 2'd0;
    endcase
  end
endmodule

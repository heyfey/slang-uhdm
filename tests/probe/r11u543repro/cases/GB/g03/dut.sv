// a case-generate (named arm) then an unnamed if in an unnamed block
module dut(input logic x, input logic y, output wire a, output wire b);
  parameter int P = 2, Q = 1;
  if (P == 2) begin
    case (Q)
      1: begin : u1
        xor g1(a, x, y);
      end
      default: begin : u1
        xnor g1(a, x, y);
      end
    endcase
    if (1) begin
      xnor g2(b, x, y);
    end
  end
endmodule

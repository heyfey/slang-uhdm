// second construct first: an unnamed if whose first child is a case (unnamed arms), then an if
module dut(input logic x, input logic y, output wire a, output wire b);
  parameter int Q = 0;
  if (1) begin
    case (Q)
      0: begin
        and g1(a, x, y);
      end
      default: begin
        or g1(a, x, y);
      end
    endcase
    if (Q == 0) begin
      xor g2(b, x, y);
    end
  end
endmodule

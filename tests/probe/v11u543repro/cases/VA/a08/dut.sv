// case generate with unnamed arms each holding two unnamed ifs
module dut(input logic x, input logic y, output wire a, output wire b);
  parameter int S = 1;
  case (S)
    0: begin
      if (1) begin
        and g1(a, x, y);
      end
      if (1) begin
        and g2(b, x, y);
      end
    end
    default: begin
      if (1) begin
        or g1(a, x, y);
      end
      if (1) begin
        or g2(b, x, y);
      end
    end
  endcase
endmodule

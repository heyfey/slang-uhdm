// four siblings in an unnamed block: if, if, case, for
module dut(input logic x, input logic y, output wire [5:0] o);
  parameter int P = 1;
  if (P) begin
    if (1) begin
      and g1(o[0], x, y);
    end
    if (P == 1) begin
      or g2(o[1], x, y);
    end
    case (P)
      1: begin
        xor g3(o[2], x, y);
      end
      default: begin
        xnor g3(o[2], x, y);
      end
    endcase
    for (genvar i = 3; i < 6; i++) begin
      nand g4(o[i], x, y);
    end
  end
endmodule

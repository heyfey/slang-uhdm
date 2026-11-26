// gates in two sibling unnamed if-generates inside an unnamed block
module dut(input logic x, input logic y, output wire a, output wire b);
  parameter int P = 2;
  if (P == 2) begin
    if (1) begin
      and g1(a, x, y);
    end
    if (1) begin
      or g2(b, x, y);
    end
  end
endmodule

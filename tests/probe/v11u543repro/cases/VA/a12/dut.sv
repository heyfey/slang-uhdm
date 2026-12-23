// named child whose name contains genblk, then an unnamed if
module dut(input logic x, input logic y, output wire a, output wire b);
  if (1) begin
    if (1) begin : my_genblk
      and g1(a, x, y);
    end
    if (1) begin
      or g2(b, x, y);
    end
  end
endmodule

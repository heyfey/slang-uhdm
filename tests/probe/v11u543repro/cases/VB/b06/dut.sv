// a named child whose name starts with genblk_ (not a counter name)
module dut(input logic x, input logic y, output wire a, output wire b);
  if (1) begin
    if (1) begin : genblk_x
      and g1(a, x, y);
    end
    if (1) begin
      or g2(b, x, y);
    end
  end
endmodule

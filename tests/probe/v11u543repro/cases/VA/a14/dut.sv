// non-trigger hoisted child has a grandchild with a gate
module dut(input logic x, input logic y, output wire a, output wire b, output wire c);
  if (1) begin
    if (1) begin
      and g1(a, x, y);
    end
    if (1) begin
      or g2(b, x, y);
      if (1) begin
        xor g3(c, x, y);
      end
    end
  end
endmodule

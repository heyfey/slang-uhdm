// grandchild with a gate under a hoisted genblk1 (same-name trigger) child, plus a genblk2 sibling with a gate grandchild
module dut(input logic x, input logic y, output wire a, output wire b);
  if (1) begin
    if (1) begin
      if (1) begin : n
        and g1(a, x, y);
      end
    end
    if (1) begin
      if (1) begin : m
        or g2(b, x, y);
      end
    end
  end
endmodule

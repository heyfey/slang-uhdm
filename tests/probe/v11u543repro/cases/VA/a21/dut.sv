// depth 3, mixed named and unnamed, sibling counts 1-3
module dut(input logic x, input logic y, output wire [5:0] o);
  if (1) begin
    if (1) begin : n1
      if (1) begin
        and g1(o[0], x, y);
      end
      if (1) begin
        or g2(o[1], x, y);
      end
    end
    if (1) begin
      if (1) begin
        xor g3(o[2], x, y);
      end
    end
    if (1) begin
      if (1) begin
        nand g4(o[3], x, y);
      end
      if (1) begin : n2
        nor g5(o[4], x, y);
      end
      if (1) begin
        xnor g6(o[5], x, y);
      end
    end
  end
endmodule

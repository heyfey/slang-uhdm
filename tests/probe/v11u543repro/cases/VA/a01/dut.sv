// depth 3: unnamed if > unnamed if > two unnamed ifs, gates at the leaves
module dut(input logic x, input logic y, output wire a, output wire b);
  if (1) begin
    if (1) begin
      if (1) begin
        and g1(a, x, y);
      end
      if (1) begin
        or g2(b, x, y);
      end
    end
  end
endmodule

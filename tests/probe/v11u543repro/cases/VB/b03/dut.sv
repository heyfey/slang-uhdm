// direct nesting without begin: if (1) if (1) begin ... end, then a sibling
module dut(input logic x, input logic y, output wire a, output wire b);
  if (1)
    if (1) begin
      and g1(a, x, y);
    end
  if (1) begin
    if (1) begin
      or g2(b, x, y);
    end
    if (1) begin : nm
      xor g3(a, x, y);
    end
  end
endmodule

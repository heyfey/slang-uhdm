// mixed: unnamed, named, unnamed siblings in an unnamed block
module dut(input logic x, input logic y, output wire a, output wire b, output wire c);
  if (1) begin
    if (1) begin
      and g1(a, x, y);
    end
    if (1) begin : nm
      or g2(b, x, y);
    end
    if (1) begin
      xor g3(c, x, y);
    end
  end
endmodule

// generate region: unnamed if holding a named and an unnamed if
module dut(input logic x, input logic y, output wire a, output wire b);
  generate
    if (1) begin
      if (1) begin : nm
        and g1(a, x, y);
      end
      if (1) begin
        or g2(b, x, y);
      end
    end
  endgenerate
endmodule

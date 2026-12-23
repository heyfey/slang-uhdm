// generate region holding two unnamed blocks one level deeper inside a named block
module dut(input logic x, input logic y, output wire a, output wire b);
  generate
    if (1) begin : top
      if (1) begin
        if (1) begin
          and g1(a, x, y);
        end
        if (1) begin
          or g2(b, x, y);
        end
      end
    end
  endgenerate
endmodule

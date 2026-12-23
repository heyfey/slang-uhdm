// two unnamed blocks at top, each with two unnamed ifs
module dut(input logic x, input logic y, output wire [3:0] o);
  if (1) begin
    if (1) begin
      and g1(o[0], x, y);
    end
    if (1) begin
      or g2(o[1], x, y);
    end
  end
  if (1) begin
    if (1) begin
      nand g3(o[2], x, y);
    end
    if (1) begin
      nor g4(o[3], x, y);
    end
  end
endmodule

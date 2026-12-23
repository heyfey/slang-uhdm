// unnamed block holds a variable and two unnamed ifs
module dut(input logic x, input logic y, output wire a, output wire b);
  if (1) begin
    logic v;
    assign v = x;
    if (1) begin
      and g1(a, v, y);
    end
    if (1) begin
      or g2(b, v, y);
    end
  end
endmodule

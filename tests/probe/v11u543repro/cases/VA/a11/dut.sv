// unnamed else-if chain, the taken arm holds two unnamed ifs
module dut(input logic x, input logic y, output wire a, output wire b);
  parameter int P = 2;
  if (P == 0) begin
    and g0(a, x, y);
  end else if (P == 2) begin
    if (1) begin
      and g1(a, x, y);
    end
    if (1) begin
      or g2(b, x, y);
    end
  end else begin
    xor g3(a, x, y);
  end
endmodule

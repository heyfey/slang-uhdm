// a named child with a gate, then an unnamed child with a gate
module dut(input logic x, input logic y, output wire a, output wire b);
  parameter int P = 2;
  if (P == 2) begin
    if (1) begin : nm
      and g1(a, x, y);
    end
    if (1) begin
      or g2(b, x, y);
    end
  end
endmodule

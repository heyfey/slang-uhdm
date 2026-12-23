// same module, two instances, parameters select different arms, each arm two unnamed ifs
module sub #(parameter int M = 0) (input logic x, input logic y, output wire a, output wire b);
  if (M == 0) begin
    if (1) begin
      and g1(a, x, y);
    end
    if (1) begin
      or g2(b, x, y);
    end
  end else begin
    if (1) begin
      nand g1(a, x, y);
    end
    if (M > 1) begin
      nor g2(b, x, y);
    end else begin
      xor g2(b, x, y);
    end
  end
endmodule
module dut(input logic x, input logic y, output wire [3:0] o);
  sub #(0) s0(x, y, o[0], o[1]);
  sub #(2) s1(x, y, o[2], o[3]);
endmodule

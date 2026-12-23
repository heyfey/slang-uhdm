// an unnamed if: genblk1 trigger, then an unnamed for (non-trigger) with gates
module dut(input logic [1:0] x, input logic [1:0] y, output wire a, output wire [1:0] b);
  if (1) begin
    if (1) begin
      and g1(a, x[0], y[0]);
    end
    for (genvar i = 0; i < 2; i++) begin
      or g2(b[i], x[i], y[i]);
    end
  end
endmodule

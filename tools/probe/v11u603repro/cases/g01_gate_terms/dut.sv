module dut(input logic a, input logic b, input logic [1:0] c, output wire [1:0] y, output wire [1:0] z);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      wire t;
      and g1(t, a, b);
      or #1 g2(y[i], t, c[i]);
      nand (strong0, weak1) g3(z[i], a & b, t);
    end
  end
endmodule

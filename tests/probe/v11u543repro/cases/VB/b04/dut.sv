// generate region: unnamed for body with a named if and an unnamed if
module dut(input logic [1:0] x, input logic [1:0] y, output wire [1:0] a, output wire [1:0] b);
  generate
    for (genvar i = 0; i < 2; i++) begin
      if (1) begin : nm
        and g1(a[i], x[i], y[i]);
      end
      if (1) begin
        or g2(b[i], x[i], y[i]);
      end
    end
  endgenerate
endmodule

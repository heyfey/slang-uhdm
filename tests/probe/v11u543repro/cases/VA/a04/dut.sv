// generate loop body holds two unnamed ifs with gates
module dut(input logic [3:0] x, input logic [3:0] y, output wire [3:0] a, output wire [3:0] b);
  for (genvar i = 0; i < 4; i++) begin : L
    if (i % 2 == 0) begin
      and g1(a[i], x[i], y[i]);
    end else begin
      or g1(a[i], x[i], y[i]);
    end
    if (1) begin
      xor g2(b[i], x[i], y[i]);
    end
  end
endmodule

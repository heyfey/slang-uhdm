module top(input logic clk, input logic i, output logic q);
  for (genvar k = 0; k < 1; k = k + 1) begin : gen
    if (k == 0) begin : inner
      (* keep *)
      logic a;
      always_ff @(posedge clk) a <= i;
    end
  end
  assign q = gen[0].inner.a;
endmodule

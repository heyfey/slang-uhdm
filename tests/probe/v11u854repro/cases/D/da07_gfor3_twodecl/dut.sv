module top(input logic clk, input logic i, output logic q);
  for (genvar k = 0; k < 3; k = k + 1) begin : gen
    (* keep *)
    logic a, b;
    always_ff @(posedge clk) begin a <= i; b <= a; end
  end
  assign q = gen[2].b;
endmodule

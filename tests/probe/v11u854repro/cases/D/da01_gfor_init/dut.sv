module top(input logic clk, input logic i, output logic q);
  for (genvar k = 0; k < 1; k = k + 1) begin : gen
    (* keep *)
    logic a = 1'b0;
    always_ff @(posedge clk) a <= i;
  end
  assign q = gen[0].a;
endmodule

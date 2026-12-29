module top(input logic clk, input logic i, output logic q);
  for (genvar k = 0; k < 2; k = k + 1) begin : gen
    (* keep *)
    int a = 1, b = 2;
  end
  assign q = gen[1].a == gen[1].b;
endmodule

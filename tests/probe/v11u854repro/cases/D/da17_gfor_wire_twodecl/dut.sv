module top(input logic clk, input logic i, output logic q);
  for (genvar k = 0; k < 1; k = k + 1) begin : gen
    (* keep *)
    wire w1, w2;
    assign w1 = i;
    assign w2 = w1;
  end
  assign q = gen[0].w2;
endmodule

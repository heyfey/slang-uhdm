module top(input logic clk, input logic i, output logic q);
  for (genvar k = 0; k < 1; k = k + 1) begin : gen
    (* first *) (* keep *)
    wire w;
    assign w = i;
  end
  assign q = gen[0].w;
endmodule

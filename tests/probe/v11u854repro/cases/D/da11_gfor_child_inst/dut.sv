module sub(input logic clk, input logic i, output logic q);
  (* keep *)
  logic a;
  always_ff @(posedge clk) a <= i;
  assign q = a;
endmodule

module top(input logic clk, input logic i, output logic q);
  for (genvar k = 0; k < 1; k = k + 1) begin : gen
    sub u(.clk(clk), .i(i), .q(q));
  end
endmodule

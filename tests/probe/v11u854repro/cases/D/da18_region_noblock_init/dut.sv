module top(input logic clk, input logic i, output logic q);
  generate
    (* keep *)
    logic a = 1'b0;
    always_ff @(posedge clk) a <= i;
  endgenerate
  assign q = a;
endmodule

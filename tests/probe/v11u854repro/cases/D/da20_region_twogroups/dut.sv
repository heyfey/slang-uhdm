module top(input logic clk, input logic i, output logic q);
  generate
    (* first *) (* keep *)
    logic a;
    always_ff @(posedge clk) a <= i;
  endgenerate
  assign q = a;
endmodule

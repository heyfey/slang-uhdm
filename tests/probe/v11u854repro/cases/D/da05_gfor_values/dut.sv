module top(input logic clk, input logic i, output logic q);
  for (genvar k = 0; k < 1; k = k + 1) begin : gen
    (* ram_style = "block", keep = 1, depth = 4'h3 *)
    logic a;
    always_ff @(posedge clk) a <= i;
  end
  assign q = gen[0].a;
endmodule

module top(input logic clk, input logic [3:0] i, output logic [3:0] q);
  typedef logic [3:0] t_t;
  for (genvar k = 0; k < 1; k = k + 1) begin : gen
    (* keep *)
    t_t a;
    always_ff @(posedge clk) a <= i;
  end
  assign q = gen[0].a;
endmodule

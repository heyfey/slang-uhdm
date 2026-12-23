module top #(parameter T = "G") (input logic clk, input logic d, output logic q);
  reg q_reg = 1'b0;
  if (T == "G") begin : g
    always @(posedge clk) q_reg <= d;
    assign q = q_reg;
  end
endmodule

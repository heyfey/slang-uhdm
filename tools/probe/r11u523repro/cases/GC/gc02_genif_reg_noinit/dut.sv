module top #(parameter T = "G") (input logic clk, input logic d, output logic q);
  if (T == "X") begin
    assign q = d;
  end else begin
    reg q_reg;
    always @(posedge clk) q_reg <= d;
    assign q = q_reg;
  end
endmodule

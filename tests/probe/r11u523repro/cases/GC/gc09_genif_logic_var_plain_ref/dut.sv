module top #(parameter T = "G") (input logic clk, input logic d, output logic q);
  if (T == "X") begin
    assign q = d;
  end else begin
    logic q_l;
    always @(posedge clk) q_l <= d;
    assign q = q_l;
  end
endmodule

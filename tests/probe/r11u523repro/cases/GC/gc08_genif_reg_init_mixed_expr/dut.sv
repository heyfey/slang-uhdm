module top #(parameter T = "G", parameter K = 2) (input logic clk, input logic [3:0] d, output logic [3:0] q);
  if (T == "G") begin : g
    logic [3:0] r = 4'h1;
    always @(posedge clk) r <= d;
    assign q = r + K;
  end
endmodule

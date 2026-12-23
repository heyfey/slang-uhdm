module top(input logic clk, input logic [1:0] d, output logic [1:0] q);
  for (genvar i = 0; i < 2; i++) begin : g
    logic [3:0] r = 4'h5;
    always @(posedge clk) r <= {r[2:0], d[i]};
    assign q[i] = r[3];
  end
endmodule

// a named child first, then an unnamed child (genblk2), in an unnamed block
module dut(input logic clk, input logic [1:0] d, output logic a, output logic b);
  parameter bit P = 1'b1;
  if (P) begin
    if (P) begin : nm
      always_ff @(posedge clk) a <= d[0];
    end
    if (P) begin
      always_ff @(posedge clk) b <= d[1];
    end
  end
endmodule

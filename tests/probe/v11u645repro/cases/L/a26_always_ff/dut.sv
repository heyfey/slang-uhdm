module top(input logic clk, output logic [3:0] o);
  let A = 1;
  always_ff @(posedge clk) o <= A;
endmodule

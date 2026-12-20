module child(input logic clk);
  logic [0:63] arr [0:7];
  always_ff @(posedge clk) arr[0] <= arr[0] + 64'd1;
endmodule
module top(input logic clk, output logic [0:31] o);
  child u(.clk(clk));
  assign o = u.arr[3][0:31];
endmodule

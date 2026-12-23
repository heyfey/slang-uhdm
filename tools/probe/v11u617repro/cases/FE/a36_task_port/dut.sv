module top #(parameter int W = 5) (input logic clk, input logic [W-1:0] a, output logic z);
  task automatic t(); z = 0; foreach (a[k]) z ^= a[k]; endtask
  always_ff @(posedge clk) t();
endmodule

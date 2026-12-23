module top #(parameter N = 3) (input logic clk, input logic [7:0] a, output logic [7:0] y);
  task automatic t(input logic [7:0] x, output logic [7:0] r);
    logic [7:0] m [N:-N];
    m[0] = x;
    r = m[0];
  endtask
  always_ff @(posedge clk) t(a, y);
endmodule

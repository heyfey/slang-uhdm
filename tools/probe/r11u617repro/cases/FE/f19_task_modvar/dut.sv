module dut #(parameter int N = 3) (input logic clk, input logic [N-1:0] s, output logic [N-1:0] q);
  logic [N-1:0] x;
  assign x = s;
  task automatic cp();
    foreach (x[i]) q[i] = x[i];
  endtask
  always_ff @(posedge clk) cp();
endmodule

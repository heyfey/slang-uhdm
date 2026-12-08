module dut #(parameter int N = 3) (input logic clk, output logic o);
  logic [N-1:0] v = '1;
  always_ff @(posedge clk) begin
    o <= 1'b0;
    foreach (v[i]) o <= o | v[i];
  end
endmodule

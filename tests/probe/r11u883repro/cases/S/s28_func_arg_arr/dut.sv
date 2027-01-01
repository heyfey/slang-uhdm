module t(input clk, output logic signed [7:0] o);
  logic signed [7:0] m [1:0];
  function automatic logic signed [7:0] f(input logic signed [7:0] a [1:0]);
    return a[0];
  endfunction
  always @(posedge clk) o <= f(m);
endmodule

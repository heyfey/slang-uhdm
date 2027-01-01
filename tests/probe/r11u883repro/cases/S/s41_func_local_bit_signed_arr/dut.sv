module t(input clk, output logic signed [7:0] o);
  function automatic logic signed [7:0] f(input logic signed [7:0] a);
    bit signed [7:0] m [2];
    m[0] = a;
    return m[0];
  endfunction
  always @(posedge clk) o <= f(o);
endmodule

module t(input clk, output logic [7:0] o);
  function automatic logic [7:0] f(input logic [7:0] a);
    logic [7:0] m [3:0];
    m[0] = a;
    return m[0];
  endfunction
  always @(posedge clk) o <= f(o);
endmodule

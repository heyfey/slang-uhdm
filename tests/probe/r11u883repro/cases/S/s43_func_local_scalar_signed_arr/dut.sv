module t(input clk, output logic o);
  function automatic logic f(input logic a);
    logic signed m [3:0];
    m[0] = a;
    return m[0];
  endfunction
  always @(posedge clk) o <= f(o);
endmodule

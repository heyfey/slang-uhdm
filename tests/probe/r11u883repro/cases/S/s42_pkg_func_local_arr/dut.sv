package p;
  function automatic logic signed [7:0] f(input logic signed [7:0] a);
    logic signed [7:0] m [3:0];
    m[0] = a;
    return m[0];
  endfunction
endpackage
module t(input clk, output logic signed [7:0] o);
  always @(posedge clk) o <= p::f(o);
endmodule

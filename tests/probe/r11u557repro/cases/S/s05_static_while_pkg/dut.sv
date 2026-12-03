// § requireConstantEval557: a package's non-automatic function with a while loop
package p;
  function [7:0] f(input [7:0] n);
    integer i;
    begin
      f = 0; i = 0;
      while (i < n) begin f = f + 8'd2; i = i + 1; end
    end
  endfunction
endpackage
module dut (output [7:0] y);
  assign y = p::f(8'd3);
endmodule

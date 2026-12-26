module top(input logic [1:0] a, input logic b, output logic [31:0] o);
  function [31:0] f(input inv, input [1:0] k);
    f = inv ? {30'b0, k} : 32'd0;
  endfunction
  assign o = f(b, a);
endmodule

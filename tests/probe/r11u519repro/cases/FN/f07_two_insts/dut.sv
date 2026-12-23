module c #(parameter W = 4) (input logic [W-1:0] a, output logic [W-1:0] o);
  function [W-1:0] f(input [W-1:0] x);
    f = 0;
    f = f | x;
  endfunction
  assign o = f(a);
endmodule
module dut(input logic [7:0] a, output logic [7:0] o);
  c #(.W(4)) u0 (.a(a[3:0]), .o(o[3:0]));
  c #(.W(4)) u1 (.a(a[7:4]), .o(o[7:4]));
endmodule

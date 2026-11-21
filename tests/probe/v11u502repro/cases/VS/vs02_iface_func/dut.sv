// v11u502 VS: a non-ANSI interface function with an array local and an initialised local.
interface ifc;
  logic [3:0] d;
  function [3:0] f;
    input [3:0] x;
    reg [3:0] t [0:1];
    integer k = 1;
    begin
      t[k] = x;
      f = t[1];
    end
  endfunction
endinterface
module top;
  ifc i();
  assign i.d = i.f(4'd3);
endmodule

module dut(output wire [1:0] out);
  function [1:0] f(input [1:0] a);
    reg [3:0] st[4][2];
    begin
      st[1][0][2] = 1'b1;
      f = a;
    end
  endfunction
  assign out = f(2'd3);
endmodule

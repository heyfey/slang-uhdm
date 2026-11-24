module dut(output wire [1:0] out);
  function [1:0] f(input [1:0] a);
    begin
      int st[4][2];
      st[1][0] = 5;
      f = a;
    end
  endfunction
  assign out = f(2'd3);
endmodule

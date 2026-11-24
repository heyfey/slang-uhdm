module dut(output wire [1:0] out);
  function [1:0] f(input [1:0] a);
    int st[4][2];
    begin
      st[1][0] = 5;
      f = st[1][0];
    end
  endfunction
  assign out = f(2'd3);
endmodule

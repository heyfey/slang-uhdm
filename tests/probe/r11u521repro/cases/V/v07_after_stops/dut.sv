module dut(output wire [1:0] out);
  function [1:0] f(input [1:0] a);
    reg [3:0] st[4];
    reg [1:0] t;
    begin
      st[1][2] = 1'b1;
      t = 2'd1;
      f = a ^ t;
    end
  endfunction
  assign out = f(2'd3);
endmodule

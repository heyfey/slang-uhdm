module dut(output wire [1:0] out);
  function [1:0] f(input [1:0] a);
    reg [3:0] st[4];
    st[1] = 4'd0;
    st[1][2] |= 1'b1;
    f = a ^ st[1][1:0];
  endfunction
  assign out = f(2'd3);
endmodule

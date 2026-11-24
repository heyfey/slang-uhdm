module dut(output wire [1:0] out);
  function [1:0] f(input [1:0] a);
    reg [3:0] st[4];
    integer i;
    begin
      for (i = 0; i < 4; i = i + 1) begin
        st[i] = 4'b0;
        st[i][i] = 1'b1;
      end
      f = st[0] ^ a;
    end
  endfunction
  assign out = f(2'd3);
endmodule

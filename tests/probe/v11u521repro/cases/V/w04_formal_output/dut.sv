module dut(output wire [1:0] out);
  function [1:0] f(input [1:0] a, inout [3:0][3:0] o);
    o[1][2] = 1'b1;
    f = a;
  endfunction
  logic [3:0][3:0] q;
  assign out = 2'd0;
  always_comb begin
    q = '0;
    void'(f(2'd3, q));
  end
endmodule

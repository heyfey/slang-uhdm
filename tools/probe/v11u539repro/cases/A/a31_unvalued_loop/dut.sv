// unvalued actual with a loop (the rgg8 territory, must not move)
module dut (input [7:0] x, output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    logic [7:0] t;
    t = 8'd0;
    for (int i = 0; i < 3; i++) t = t + 8'd1;
    return 8'd5;
  endfunction
  assign y = f(x);
endmodule

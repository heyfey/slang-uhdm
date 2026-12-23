// an executed return ahead of a loop
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    return 8'd4;
    for (int i = 0; i < 4; i++) f = 8'd9;
  endfunction
  assign y = f(1);
endmodule

// outer function returns an inner loop function's value
module dut (output [7:0] y);
  function logic [7:0] g(input [7:0] d);
    g = 8'd1;
    for (int i = 0; i < 3; i++) g = g + 8'd1;
  endfunction
  function logic [7:0] f(input [7:0] d);
    return g(8'd2);
  endfunction
  assign y = f(1);
endmodule

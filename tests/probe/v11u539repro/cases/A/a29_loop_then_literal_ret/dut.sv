// loop over a local followed by a sized decimal return: DECLITUINT on a loop function
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    int t;
    for (int i = 0; i < 4; i++) t = i;
    return 8'd11;
  endfunction
  assign y = f(1);
endmodule

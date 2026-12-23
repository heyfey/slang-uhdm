// for loop writes a local nobody reads later; the return literal follows
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    int t;
    t = 0;
    for (int i = 0; i < 4; i++) t = t + i;
    f = 8'd3;
  endfunction
  assign y = f(1);
endmodule

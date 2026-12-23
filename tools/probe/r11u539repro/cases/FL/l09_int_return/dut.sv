// an int-returning function accumulating in a loop
module dut (output [31:0] y);
  function automatic int f(input int n);
    f = 1;
    for (int k = 0; k < 4; k++) f = f * 2;
  endfunction
  assign y = f(0);
endmodule

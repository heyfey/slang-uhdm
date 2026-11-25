// for loop that never runs, int return, unsized literal
module dut (output [31:0] y);
  function int f(input int d);
    f = 5;
    for (int i = 0; i < 0; i++) f = 9;
  endfunction
  assign y = f(1);
endmodule

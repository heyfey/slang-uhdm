// the loop re-stores an equal literal: same value, a different object
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    f = 8'h05;
    for (int i = 0; i < 2; i++) f = 8'h05;
  endfunction
  assign y = f(1);
endmodule

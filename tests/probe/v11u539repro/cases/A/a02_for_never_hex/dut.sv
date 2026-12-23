// for loop that never runs, logic return, hex stored literal
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    f = 8'h2a;
    for (int i = 0; i < 0; i++) f = 8'h11;
  endfunction
  assign y = f(1);
endmodule

// for loop whose return sits under an if (not seen by hasReturn)
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    f = 8'd1;
    for (int i = 0; i < 4; i++) if (i == 2) return 8'd7;
  endfunction
  assign y = f(1);
endmodule

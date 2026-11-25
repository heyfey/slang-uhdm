// loop that never runs, logic return, sized decimal, wider target
module dut (output [15:0] y);
  function logic [7:0] f(input [7:0] d);
    f = 8'd5;
    for (int i = 0; i < 0; i++) f = f + 8'd1;
  endfunction
  assign y = f(1);
endmodule

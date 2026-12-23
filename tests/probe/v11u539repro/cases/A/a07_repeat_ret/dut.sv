// repeat writes the return variable
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    f = 8'd1;
    repeat (3) f = f + 8'd2;
  endfunction
  assign y = f(1);
endmodule

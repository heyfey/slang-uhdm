// literal wider than the 64-bit return
module dut (output [31:0] y);
  function logic [63:0] f(input [7:0] d);
    return 70'd5;
  endfunction
  assign y = f(1);
endmodule

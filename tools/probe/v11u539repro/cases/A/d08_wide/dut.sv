// 64-bit return, all-ones decimal
module dut (output [31:0] y);
  function logic [63:0] f(input [7:0] d);
    return 64'd18446744073709551615;
  endfunction
  assign y = f(1);
endmodule

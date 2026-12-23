// signed 65-bit literal with 64 active bits into a 64-bit return
module dut (output [31:0] y);
  function logic [63:0] f(input [7:0] d);
    return 65'sd18446744073709551615;
  endfunction
  assign y = f(1);
endmodule

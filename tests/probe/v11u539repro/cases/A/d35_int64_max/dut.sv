// the largest sized decimal at or below INT64_MAX into a 64-bit logic return
module dut (output [63:0] y);
  function logic [63:0] f(input [7:0] d);
    return 64'd9223372036854775807;
  endfunction
  assign y = f(1);
endmodule

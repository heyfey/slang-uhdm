// 65-bit return (abstains)
module dut (output [31:0] y);
  function logic [64:0] f(input [7:0] d);
    return 65'd5;
  endfunction
  assign y = f(1);
endmodule

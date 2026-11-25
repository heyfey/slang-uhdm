// concatenation target of a sized-decimal fold
module dut (output [3:0] a, output [11:0] b);
  function logic [7:0] f(input [7:0] d);
    return 8'd9;
  endfunction
  assign {a, b} = f(1);
endmodule

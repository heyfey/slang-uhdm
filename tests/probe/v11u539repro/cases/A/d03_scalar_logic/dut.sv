// scalar logic return
module dut (output [31:0] y);
  function logic f(input [7:0] d);
    return 1'd1;
  endfunction
  assign y = f(1);
endmodule

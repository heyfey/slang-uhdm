// search loop returning a sized decimal on its first iteration
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    for (int i = 0; i < 4; i++) return 8'd13;
    return 8'd0;
  endfunction
  assign y = f(1);
endmodule

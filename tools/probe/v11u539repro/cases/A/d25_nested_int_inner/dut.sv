// logic-vector outer function returns an int inner function's literal
module dut (output [31:0] y);
  function int g(input int d);
    return 8'd9;
  endfunction
  function logic [7:0] f(input [7:0] d);
    return g(1);
  endfunction
  assign y = f(1);
endmodule

// int outer function returns a logic-vector inner function's literal
module dut (output [31:0] y);
  function logic [7:0] g(input [7:0] d);
    return 8'd9;
  endfunction
  function int f(input int d);
    return g(1);
  endfunction
  assign y = f(1);
endmodule

// lhs narrower than the return type
module dut (output [3:0] y);
  function logic [7:0] f(input [7:0] d);
    return 8'd9;
  endfunction
  assign y = f(1);
endmodule

// unsized based decimal literal
module dut (output [31:0] y);
  function logic [7:0] f(input [7:0] d);
    return 'd5;
  endfunction
  assign y = f(1);
endmodule

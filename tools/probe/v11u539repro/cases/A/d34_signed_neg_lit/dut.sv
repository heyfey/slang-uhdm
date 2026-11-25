// unary minus on a signed decimal (not a literal)
module dut (output [31:0] y);
  function logic signed [7:0] f(input [7:0] d);
    return -8'sd3;
  endfunction
  assign y = f(1);
endmodule

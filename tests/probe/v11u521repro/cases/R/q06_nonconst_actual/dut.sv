module dut(input [31:0] x, output [31:0] y);
  function automatic [31:0] pw(input [31:0] b, input [31:0] e);
    if (e > 0) pw = b * pw(b, e - 1);
    else pw = 1;
  endfunction
  assign y = pw(x, 3);
endmodule

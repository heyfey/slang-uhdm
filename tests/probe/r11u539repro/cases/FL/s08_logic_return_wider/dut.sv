// explicit logic return wider than the literal, return statement form
module dut (output [15:0] y);
  function automatic logic [15:0] f(input [3:0] n);
    return 4'd9;
  endfunction
  assign y = f(4'd0);
endmodule

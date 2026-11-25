// signed logic return, sized signed decimal above the positive range
module dut (output [31:0] y);
  function logic signed [7:0] f(input [7:0] d);
    return 8'sd200;
  endfunction
  assign y = f(1);
endmodule

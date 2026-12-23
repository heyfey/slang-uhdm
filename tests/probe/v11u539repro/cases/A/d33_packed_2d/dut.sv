// two-dimensional packed logic return
module dut (output [31:0] y);
  function logic [1:0][3:0] f(input [7:0] d);
    return 8'd9;
  endfunction
  assign y = f(1);
endmodule

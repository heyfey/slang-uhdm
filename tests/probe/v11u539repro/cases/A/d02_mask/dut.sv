// return narrower than the literal: masked to the return width
module dut (output [31:0] y);
  function reg [3:0] f(input [7:0] d);
    return 8'd200;
  endfunction
  assign y = f(1);
endmodule

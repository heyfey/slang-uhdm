// the folded constant is the literal ACTUAL handed through a formal
module dut (output [31:0] y);
  function logic [7:0] f(input logic [7:0] a);
    return a;
  endfunction
  assign y = f(8'd9);
endmodule

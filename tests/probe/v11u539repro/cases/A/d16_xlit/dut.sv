// decimal x literal
module dut (output [31:0] y);
  function logic [7:0] f(input [7:0] d);
    return 8'dx;
  endfunction
  assign y = f(1);
endmodule

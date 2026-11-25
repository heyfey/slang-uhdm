// typedef'd logic-vector return
module dut (output [31:0] y);
  typedef logic [7:0] b_t;
  function b_t f(input [7:0] d);
    return 8'd9;
  endfunction
  assign y = f(1);
endmodule

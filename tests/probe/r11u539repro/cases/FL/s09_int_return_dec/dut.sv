// an int return type: int_typespec, the law abstains
module dut (output [31:0] y);
  function automatic int f(input int n);
    return 8'd9;
  endfunction
  assign y = f(0);
endmodule

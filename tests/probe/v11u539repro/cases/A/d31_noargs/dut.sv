// argument-less function, sized decimal
module dut (output [31:0] y);
  function logic [7:0] f();
    return 8'd9;
  endfunction
  assign y = f();
endmodule

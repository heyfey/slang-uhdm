// a bit-vector return type: no logic_typespec, the law abstains
module dut (output [7:0] y);
  function bit [7:0] f(input [3:0] n);
    f = 8'd9;
  endfunction
  assign y = f(4'd0);
endmodule

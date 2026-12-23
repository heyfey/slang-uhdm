// an implicit net target
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    return 8'd9;
  endfunction
  assign w = f(1);
  assign y = {7'd0, w};
endmodule

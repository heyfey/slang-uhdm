// a part-select target
module dut (output [15:0] y);
  function logic [7:0] f(input [7:0] d);
    return 8'd9;
  endfunction
  assign y[7:0] = f(1);
  assign y[15:8] = 8'd0;
endmodule

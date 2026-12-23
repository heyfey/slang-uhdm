// the loop accumulates a LOCAL; a return reads it
module dut (output [15:0] y);
  function automatic [15:0] f(input [3:0] n);
    logic [15:0] r;
    r = 16'h0001;
    for (int k = 0; k < 4; k++) r = r << 1;
    return r;
  endfunction
  assign y = f(4'd3);
endmodule

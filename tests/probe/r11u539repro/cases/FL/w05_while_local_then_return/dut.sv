// a while loop accumulates a local; a return reads it
module dut (output [15:0] y);
  function automatic [15:0] f(input [3:0] n);
    logic [15:0] r;
    int k;
    r = 16'd1; k = 0;
    while (k < 3) begin r = r + r; k++; end
    return r;
  endfunction
  assign y = f(4'd0);
endmodule

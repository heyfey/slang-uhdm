// a straight-line compound assignment to the return variable
module dut (output [7:0] y);
  function automatic [7:0] f(input [3:0] n);
    f = 8'd1;
    f += 8'd2;
  endfunction
  assign y = f(4'd0);
endmodule

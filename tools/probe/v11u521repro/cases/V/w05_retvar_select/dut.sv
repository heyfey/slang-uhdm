module dut(output wire [15:0] out);
  function automatic logic [3:0][3:0] f(input [1:0] a);
    f = '0;
    f[1][2] = 1'b1;
  endfunction
  assign out = f(2'd3);
endmodule

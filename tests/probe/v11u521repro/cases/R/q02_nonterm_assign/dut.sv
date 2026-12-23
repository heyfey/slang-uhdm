module dut(input [31:0] x, output [31:0] y);
  function automatic [31:0] f(input [31:0] n);
    f = f(n + 1);
  endfunction
  assign y = x ? f(1) : 0;
endmodule

module dut(input wire [3:0] a, output wire [3:0] o);
  function automatic [3:0] k(input [3:0] inp); k = 4'd5; endfunction
  function automatic [3:0] g(input [3:0] x, input [3:0] y); g = x ^ y; endfunction
  assign o = g(k(a), 3);
endmodule

module dut(input wire [7:0] a, output wire [7:0] o);
  function automatic [7:0] fact(input [7:0] n); fact = (n <= 1) ? 8'd1 : n * fact(n - 1); endfunction
  assign o = fact(fact(8'd3));
endmodule

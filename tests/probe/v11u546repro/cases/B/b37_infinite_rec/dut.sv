module dut(input wire [7:0] a, output wire [7:0] o);
  function automatic [7:0] spin(input [7:0] n); spin = spin(n + 8'd1); endfunction
  function automatic [7:0] g(input [7:0] x); g = x; endfunction
  assign o = a[0] ? g(spin(8'd1)) : a;
endmodule

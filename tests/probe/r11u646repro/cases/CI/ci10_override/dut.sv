module sub #(parameter int P = f()) (output [31:0] y);
  function automatic int f(); int a, b; a = 6; b = 2; return a - b; endfunction
  assign y = P + 1;
endmodule
module dut(output [31:0] y);
  sub #(.P(7)) u(.y(y));
endmodule

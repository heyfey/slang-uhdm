module sub #(parameter int W = 1) (output [31:0] y);
  assign y = W;
endmodule
module dut(output [31:0] y);
  function automatic int f(); int a, b; a = 6; b = 2; return a - b; endfunction
  localparam int P = f();
  sub #(.W(P + 1)) u(.y(y));
endmodule

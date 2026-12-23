module m(input logic [7:0] a, output wire [31:0] o);
  assign (strong0, weak1) o = f(a);
  function automatic int f(logic [7:0] address);
    return 1'b1;
  endfunction
endmodule
module dut(input logic [7:0] a, output wire [31:0] o);
  m u0(.a(a), .o(o));
endmodule

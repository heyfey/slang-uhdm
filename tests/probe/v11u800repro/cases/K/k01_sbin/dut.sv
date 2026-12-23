module m(input logic [7:0] a, output logic [31:0] o);
  assign o = f(a);
  function automatic int f(logic [7:0] address);
    return 4'sb0101;
  endfunction
endmodule
module dut(input logic [7:0] a, output logic [31:0] o);
  m u0(.a(a), .o(o));
endmodule

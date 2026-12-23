module m(input logic [7:0] a, output logic [31:0] o);
  assign o = f(a);
  function automatic int f(logic [7:0] address);
    if (address == 0) return 1'b1;
    return 1'b0;
  endfunction
endmodule
module dut(input logic [7:0] a, output logic [31:0] o);
  m u0(.a(a), .o(o));
endmodule

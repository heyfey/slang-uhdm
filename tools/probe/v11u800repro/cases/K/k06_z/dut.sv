module m(input logic [7:0] a, output logic [31:0] o);
  assign o = f(a);
  function automatic int f(logic [7:0] address);
    return 2'b1z;
  endfunction
endmodule
module dut(input logic [7:0] a, output logic [31:0] o);
  m u0(.a(a), .o(o));
endmodule

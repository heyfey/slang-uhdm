module sub(input int p, output logic [7:0] o); assign o = p; endmodule
module dut(input logic [7:0] a [2], output logic [7:0] o);
  sub u (.p($bits(a)), .o(o));
endmodule

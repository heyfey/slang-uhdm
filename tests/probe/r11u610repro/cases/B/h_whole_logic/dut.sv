module sub(input logic [7:0] p [2], output logic [7:0] o); assign o = p[0]; endmodule
module dut(input logic [7:0] a [2], output logic [7:0] o);
  sub u (.p(a), .o(o));
endmodule

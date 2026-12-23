module sub(input logic [7:0] p, output logic [7:0] o); assign o = p; endmodule
module dut(input logic [7:0] a [2], output logic [7:0] o);
  sub u (.p(a[0] ^ 8'h1), .o(o));
endmodule

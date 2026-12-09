typedef logic [7:0] b8_t;
module sub (input logic [7:0] i, output logic [7:0] o); assign o = i; endmodule
module dut (output logic [7:0] o);
  sub u(.i(b8_t'{default: 1'b1}), .o(o));
endmodule

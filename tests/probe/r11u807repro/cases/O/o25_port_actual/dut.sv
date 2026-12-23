module sub(input logic [7:0] i, output logic [7:0] q);
  assign q = i;
endmodule
module dut(output logic [7:0] o);
  sub u(.i(8'b11111111 + 8'b00000001), .q(o));
endmodule

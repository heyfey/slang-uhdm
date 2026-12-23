module sub #(parameter [7:0] A = 8'b00000001) (output logic [7:0] q);
  assign q = A + 8'b11111111;
endmodule
module dut(output logic [7:0] o);
  sub #(.A(8'b00000000)) u(.q(o));
endmodule

module sub(output logic [7:0] q);
  assign q = 8'b11111111 + 8'b00000001;
endmodule
module dut(output logic [23:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u(.q(o[i*8 +: 8]));
  end
endmodule

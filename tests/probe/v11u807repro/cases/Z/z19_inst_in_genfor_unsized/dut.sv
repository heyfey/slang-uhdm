module c(output logic [7:0] o);
  assign o = 8'b11111111 + 1;
endmodule
module dut(output logic [23:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    c u(.o(o[i*8 +: 8]));
  end
endmodule

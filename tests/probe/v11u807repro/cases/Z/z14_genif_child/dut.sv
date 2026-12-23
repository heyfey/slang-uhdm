module c(output logic [7:0] o);
  assign o = 8'b11111111 + 8'b00000001;
endmodule
module dut(output logic [7:0] o);
  if (1) begin : g
    c u(.o(o));
  end
endmodule

module c #(parameter logic [7:0] P = 8'b00000001)(output logic [7:0] o);
  assign o = P + 8'b11111110;
endmodule
module dut(output logic [23:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    c #(.P(8'(i))) u(.o(o[i*8 +: 8]));
  end
endmodule

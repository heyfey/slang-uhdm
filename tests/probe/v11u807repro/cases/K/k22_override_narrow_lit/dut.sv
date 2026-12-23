module c #(parameter logic [15:0] P = 16'b0000000000000001)(output logic [7:0] o);
  assign o = P + 8'b00000001;
endmodule
module dut(output logic [7:0] o);
  c #(.P(8'b11111111)) u(.o(o));
endmodule

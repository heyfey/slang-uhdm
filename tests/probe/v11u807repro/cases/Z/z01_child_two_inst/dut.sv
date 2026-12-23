module c #(parameter logic [7:0] P = 8'b00000001)(output logic [7:0] o);
  assign o = P + 8'b11111111;
endmodule
module dut(output logic [7:0] o1, output logic [7:0] o2);
  c #(.P(8'b00000000)) a(.o(o1));
  c b(.o(o2));
endmodule

module c #(parameter int W = 8)(output logic [W-1:0] o);
  assign o = W'(8'b11111111) + W'(8'b00000001);
endmodule
module dut(output logic [7:0] o1, output logic [8:0] o2);
  c #(.W(8)) a(.o(o1));
  c #(.W(9)) b(.o(o2));
endmodule

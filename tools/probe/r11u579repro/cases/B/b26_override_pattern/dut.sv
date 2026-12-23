module c #(parameter logic [1:0][7:0] P = 16'h0102) (output logic [7:0] o);
  assign o = P[1];
endmodule
module dut (output logic [7:0] o);
  c #(.P('{8'd7, 8'd9})) u (.o(o));
endmodule

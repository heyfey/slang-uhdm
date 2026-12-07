module a #(parameter int W = 2) (output logic [W-1:0] o); assign o = '1; endmodule
module top (output logic [1:0] o1, output logic [3:0] o2);
  a i1(.o(o1));
  a #(.W(4)) i2(.o(o2));
endmodule

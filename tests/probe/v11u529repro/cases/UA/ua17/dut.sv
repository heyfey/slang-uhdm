module sub #(parameter int W = 40) (output logic [W-1:0] o);
  assign o = 'h80000000;
endmodule
module top(output logic [39:0] a, output logic [39:0] b);
  sub #(.W(40)) s1(a);
  sub #(.W(40)) s2(b);
endmodule

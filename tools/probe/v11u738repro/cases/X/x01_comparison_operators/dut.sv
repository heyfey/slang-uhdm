module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter int unsigned C = 10, parameter int unsigned D = 3) (output logic [11:0] o);
  leaf #(.U(C == 10)) l0 (.o(o[0]));
  leaf #(.U(C != 10)) l1 (.o(o[1]));
  leaf #(.U(C > 4))   l2 (.o(o[2]));
  leaf #(.U(C < 4))   l3 (.o(o[3]));
  leaf #(.U(C >= 10)) l4 (.o(o[4]));
  leaf #(.U(C <= 9))  l5 (.o(o[5]));
  leaf #(.U(C === 10)) l6 (.o(o[6]));
  leaf #(.U(C == D))  l7 (.o(o[7]));
  leaf #(.U(C == 10 && D == 3)) l8 (.o(o[8]));
  leaf #(.U(C == 10 || D == 4)) l9 (.o(o[9]));
  leaf #(.U(!(C == 10))) l10 (.o(o[10]));
  leaf #(.U((C == 10) ? 1'b1 : 1'b0)) l11 (.o(o[11]));
endmodule
module dut (output logic [11:0] a, output logic [11:0] b);
  mid m0 (.o(a));
  mid #(.C(11), .D(11)) m1 (.o(b));
endmodule

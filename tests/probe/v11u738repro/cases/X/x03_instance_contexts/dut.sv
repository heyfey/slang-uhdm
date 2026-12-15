package p;
  parameter int unsigned PC = 10;
endpackage
module leaf #(parameter bit U = 1'b0, parameter bit W = 1'b1) (output logic o);
  assign o = U ^ W;
endmodule
module mid #(parameter int unsigned C = 10) (output logic [8:0] o);
  localparam int unsigned LC = C + 1;
  leaf #(C == 10) pos (.o(o[0]));
  leaf #(.U(C == 10), .W(C == 11)) two (.o(o[1]));
  leaf #(.W(C == 10)) second (.o(o[2]));
  leaf #(.U(LC == 11)) viaLocal (.o(o[3]));
  leaf #(.U(p::PC == 10)) viaPkg (.o(o[4]));
  leaf #(.U(C == 10)) arr [1:0] (.o(o[6:5]));
  for (genvar k = 0; k < 2; k++) begin : g
    leaf #(.U(C == 10 + k)) lg (.o(o[7 + k]));
  end
endmodule
module top_cmp (output logic o);
  leaf #(.U(4 == 4)) lit (.o(o));
endmodule
module dut (output logic [8:0] a, output logic [8:0] b, output logic c);
  mid m0 (.o(a));
  mid #(.C(11)) m1 (.o(b));
  top_cmp t (.o(c));
endmodule

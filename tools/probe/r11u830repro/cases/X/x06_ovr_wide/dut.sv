module sub #(parameter logic [3:0] ILL = 4'bxxxx) (output logic [3:0] o);
  assign o = ILL;
endmodule

module top (output logic [3:0] o);
  sub #(.ILL(4'bx1x0)) u (.o(o));
endmodule

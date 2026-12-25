module sub #(parameter logic ILL = 1'bx) (output logic o);
  assign o = ILL;
endmodule

module top (output logic o);
  sub u (.o(o));
endmodule

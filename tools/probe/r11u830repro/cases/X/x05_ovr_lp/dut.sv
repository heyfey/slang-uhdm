module sub #(parameter logic ILL = 1'bx) (output logic o);
  assign o = ILL;
endmodule

module top (output logic o);
  localparam logic L = 1'bx;
  sub #(.ILL(L)) u (.o(o));
endmodule

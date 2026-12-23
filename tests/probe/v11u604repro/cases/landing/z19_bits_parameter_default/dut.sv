module sub #(parameter int W = $bits(struct packed { logic [4:0] a; })) (output logic [W-1:0] o);
  assign o = '0;
endmodule
module top (output logic [4:0] o);
  sub u (.o(o));
endmodule

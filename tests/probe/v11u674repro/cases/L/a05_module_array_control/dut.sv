interface types;
  logic [3:0] v;
endinterface
module sub (types t, output logic [3:0] o);
  assign o = t.v;
endmodule
module top (output logic [3:0] y [2]);
  types t ();
  sub s[2] (.t(t), .o(y));
endmodule

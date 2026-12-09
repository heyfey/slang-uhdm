interface aa_types;
  typedef logic [7:0] b_t;
  typedef b_t v_t;
endinterface
module child(aa_types p, input logic [7:0] v, output logic [7:0] o);
  typedef p.v_t v_t;
  v_t x;
  assign x = v;
  assign o = x;
endmodule
module top(input logic [7:0] v, output logic [7:0] o);
  aa_types i();
  child c(.p(i), .v(v), .o(o));
endmodule

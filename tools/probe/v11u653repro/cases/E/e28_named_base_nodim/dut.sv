module top(output logic [3:0] o);
  typedef logic [3:0] nib_t;
  enum nib_t {NB0, NB1} nv;
  assign nv = NB0;
  assign o = nv;
endmodule

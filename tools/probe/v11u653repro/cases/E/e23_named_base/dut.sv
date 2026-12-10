module top(output logic [7:0] o);
  typedef logic [3:0] nib_t;
  enum nib_t {NB0, NB1} [1:0] nv;
  assign nv = '0;
  assign o = nv;
endmodule

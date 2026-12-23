// verifier 789 grid A (range query naming a dimension): an element type named by a typedef, dimension 2
module m(output logic [7:0] o);
  typedef logic [6:0] e_t;
  e_t d [5];
  wire [7:0] n = $high(d, 2);
  assign o = n;
endmodule

module top (output logic [3:0] o);
  typedef logic [5:0] e_t;
  typedef logic [5:0] v_t;
  localparam e_t EA = 6'(19);
  assign o = EA[3:0];
endmodule

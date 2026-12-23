package pk;
  typedef logic [1:0] w_t;
  typedef struct packed { logic x; w_t [1:0] f; } r_t;
endpackage
module m (output logic o);
  pk::r_t v;
  assign v = '0;
  assign o = v.x;
endmodule
module dut (output logic o);
  m u (.o);
endmodule

module m #(parameter type T = logic) (output logic o);
  typedef union packed { logic [1:0] x; T [1:0] f; } r_t;
  r_t v;
  assign v = '0;
  assign o = v.x[0];
endmodule
module dut (output logic o);
  m u (.o);
endmodule

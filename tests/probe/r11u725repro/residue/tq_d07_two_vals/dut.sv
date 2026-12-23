package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module c #(parameter type T = logic [3:0], parameter T X = 4'h5, parameter T Y = 4'h6) (output logic o);
  assign o = ^X ^ ^Y;
endmodule
module dut (output logic o);
  c u (.o);
endmodule

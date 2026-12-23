package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module c #(parameter type T = logic [3:0], parameter T X = '0) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o);
  c #(.T(logic [7:0]), .X(8'h5)) u (.o);
endmodule

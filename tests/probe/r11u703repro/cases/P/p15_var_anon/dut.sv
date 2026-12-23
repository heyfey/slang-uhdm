package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module m #(parameter type T = struct packed { logic a; logic b; }) (output logic o);
  T [1:0] w;
  assign w = '0;
  assign o = ^w;
endmodule
module dut (output logic o);
  m  u (.o);
endmodule

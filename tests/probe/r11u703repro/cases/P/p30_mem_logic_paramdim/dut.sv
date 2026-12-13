module m #(parameter int N = 1, parameter type T = logic) (output logic o);
  typedef struct packed { logic x; T [N-1:0] f; } r_t;
  r_t v;
  assign v = '0;
  assign o = v.x;
endmodule
module dut (output logic o);
  m #(.N(2)) u (.o);
endmodule

package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  typedef logic [5:0] v_t;
endpackage
module c #(parameter type T = logic [7:0], parameter T X = 8'h5) (output logic o);
  assign o = ^X;
endmodule
module dut #(parameter P = 1) (output logic o);
  if (P == 1) begin : g
    c u (.o(o));
  end
endmodule

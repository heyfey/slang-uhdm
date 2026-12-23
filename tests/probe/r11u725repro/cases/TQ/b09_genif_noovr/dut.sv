package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module c #(parameter type T = logic [3:0], parameter T X = 4'h5) (output logic o);
  assign o = ^X;
endmodule
module dut #(parameter bit EN = 1) (output logic o);
  if (EN) begin : g
    c u (.o(o));
  end
endmodule

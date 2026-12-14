package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  typedef logic [5:0] v_t;
endpackage
module c #(parameter type T = int, parameter T X = 1) (output logic o);
  if (X == 1) begin : g
    assign o = 1'b1;
  end
endmodule
module dut (output logic o);
  c u (.o);
endmodule

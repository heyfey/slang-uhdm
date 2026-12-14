typedef enum logic [1:0] {A0, A1, A2} ue_t;
module c #(parameter type T = ue_t, parameter T X = A2) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o);
  c u (.o(o));
endmodule

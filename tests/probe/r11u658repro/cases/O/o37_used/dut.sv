module sync #(parameter int NumCopies = 1) (output logic [NumCopies-1:0] o);
  assign o = '0;
endmodule
module dut(output logic [4:0] o);
  typedef enum int {A0, A1, A2, N} e_t;
  sync #(.NumCopies(N+2)) u (.o(o));
endmodule

interface ifc #(parameter int NumCopies = 1) ();
endinterface
module dut;
  typedef enum int {A0, A1, A2, N} e_t;
  ifc #(.NumCopies(N+2)) i ();
endmodule

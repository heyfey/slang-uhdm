module dut(output logic [7:0] o);
  typedef enum logic [7:0] {A = 8'h1, B = 8'h5A} e_t;
  localparam e_t X = B;
  localparam e_t T [3] = '{default: X};
  assign o = T[1];
endmodule

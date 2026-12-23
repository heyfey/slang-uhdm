module dut(output logic [7:0] o);
  typedef logic [7:0] w_t;
  localparam w_t X = 8'h5A;
  localparam w_t T [3] = '{default: X};
  assign o = T[1];
endmodule

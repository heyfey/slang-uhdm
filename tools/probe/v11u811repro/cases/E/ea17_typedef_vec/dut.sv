module dut(output logic [7:0] o);
  typedef logic [7:0] w_t;
  localparam w_t T [3] = '{default: 8'h5A};
  assign o = 8'h0;
endmodule

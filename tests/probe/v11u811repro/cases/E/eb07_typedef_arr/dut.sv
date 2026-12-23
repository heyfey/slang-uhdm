module dut(output logic [7:0] o);
  typedef logic [7:0] arr_t [3];
  localparam arr_t T = '{default: 8'h5A};
  assign o = 8'h0;
endmodule

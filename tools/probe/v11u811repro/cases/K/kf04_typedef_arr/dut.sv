module dut(output logic [7:0] o);
  localparam logic [7:0] X = 8'h5A;
  typedef logic [7:0] arr_t [3];
  localparam arr_t T = '{default: X};
  assign o = T[1];
endmodule

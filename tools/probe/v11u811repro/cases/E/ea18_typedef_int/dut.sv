module dut(output logic [7:0] o);
  typedef int i_t;
  localparam i_t T [3] = '{default: 90};
  assign o = 8'h0;
endmodule

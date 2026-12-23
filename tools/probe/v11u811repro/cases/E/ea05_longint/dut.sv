module dut(output logic [7:0] o);
  localparam longint T [3] = '{default: 90};
  assign o = 8'h0;
endmodule

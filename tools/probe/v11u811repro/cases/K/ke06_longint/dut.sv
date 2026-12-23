module dut(output logic [7:0] o);
  localparam longint X = 90;
  localparam longint T [3] = '{default: X};
  assign o = 8'h0;
endmodule

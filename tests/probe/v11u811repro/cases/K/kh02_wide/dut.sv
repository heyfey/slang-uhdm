module dut(output logic [7:0] o);
  localparam logic [69:0] X = 70'h1;
  localparam logic [69:0] T [3] = '{default: X};
  assign o = 8'h0;
endmodule

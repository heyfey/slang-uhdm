module dut(output logic [7:0] o);
  localparam logic [7:0] X = 8'h5A;
  localparam logic [3:0] T [3] = '{default: X[3:0]};
  assign o = T[1];
endmodule

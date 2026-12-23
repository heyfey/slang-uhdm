module dut(output logic [7:0] o);
  localparam logic [7:0] X = 8'h5A;
  localparam logic [7:0] T [3] = '{0: X, 1: X, 2: X};
  assign o = T[1];
endmodule

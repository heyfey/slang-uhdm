module dut(output logic [7:0] o);
  localparam logic [7:0] Y = 8'h5A;
  localparam logic [7:0] X = Y;
  localparam logic [7:0] T [3] = '{default: X};
  assign o = T[1];
endmodule

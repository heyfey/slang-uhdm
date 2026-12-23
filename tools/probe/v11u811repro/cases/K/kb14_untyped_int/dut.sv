module dut(output logic [7:0] o);
  localparam X = 90;
  localparam logic [7:0] T [3] = '{default: X};
  assign o = T[1];
endmodule

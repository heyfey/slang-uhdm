module dut(output logic [7:0] o);
  localparam logic [7:0] X = 8'h5A;
  localparam logic [7:0] T [3] = '{1: 8'h3, default: X};
  assign o = T[1];
endmodule

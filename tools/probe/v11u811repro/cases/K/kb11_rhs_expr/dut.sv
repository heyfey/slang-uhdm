module dut(output logic [7:0] o);
  localparam logic [7:0] X = 8'h50 + 8'h0A;
  localparam logic [7:0] T [3] = '{default: X};
  assign o = T[1];
endmodule

module dut(output logic [7:0] o);
  localparam logic [7:0] X = 8'h50 + 8'h0A;
  localparam logic [7:0] T [3] = '{0: X, default: 8'h0};
  assign o = 8'h0;
endmodule

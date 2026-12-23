module dut(output logic [7:0] o);
  localparam logic [7:0] X = 8'hxA;
  localparam logic [7:0] T [3] = '{0: X, default: 8'h0};
  assign o = 8'h0;
endmodule

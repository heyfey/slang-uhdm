module dut(output logic [7:0] o);
  localparam logic signed [7:0] X = -8'sd3;
  localparam logic signed [7:0] T [3] = '{default: X};
  assign o = 8'h0;
endmodule

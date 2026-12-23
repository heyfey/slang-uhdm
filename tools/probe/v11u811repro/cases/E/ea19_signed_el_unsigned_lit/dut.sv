module dut(output logic [7:0] o);
  localparam logic signed [7:0] T [3] = '{default: 8'd5};
  assign o = 8'h0;
endmodule

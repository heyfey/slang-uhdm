module dut(output logic [7:0] o);
  localparam byte T [3] = '{default: 8'd5};
  assign o = 8'h0;
endmodule

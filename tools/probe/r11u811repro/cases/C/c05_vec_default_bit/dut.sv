module dut(output logic [7:0] o);
  localparam logic B = 1'b1;
  localparam logic [7:0] X = '{default: B};
  assign o = X;
endmodule

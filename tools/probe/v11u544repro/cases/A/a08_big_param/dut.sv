module dut (output logic [2:0][127:0] q);
  localparam logic [127:0] BIG = 1;
  assign q = '{BIG, 1, 2};
endmodule

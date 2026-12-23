module dut (output logic [7:0] o [2], output logic [31:0] n);
  typedef bit [2:0][7:0] loc_t;

  localparam bit [2:0][7:0] SUB = {8'd7, 8'd5, 8'd3};
  assign o[0] = SUB[0]; assign o[1] = SUB[2];
  assign n = 0;
endmodule

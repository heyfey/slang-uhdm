module dut (output logic [7:0] o [2], output logic [31:0] n);
  typedef bit [2:0][7:0] loc_t;
  function automatic int cnt(bit [2:0][7:0] sub);
    int c = 0;
    for (int i = 0; i < 3; ++i) c += ((sub[i] != 0) ? 1 : 0);
    return c;
  endfunction
  localparam bit [2:0][7:0] SUB = {8'd7, 8'd5, 8'd3};
  localparam int CN = cnt(SUB);
  assign o[0] = SUB[0]; assign o[1] = SUB[2];
  assign n = CN;
endmodule

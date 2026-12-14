module dut (output logic [7:0] o [2], output logic [31:0] n);
  typedef bit [2:0][7:0] loc_t;
  function automatic bit [2:0][7:0] dbl(loc_t sub);
    loc_t list;
    for (int i = 0; i < 3; ++i) list[i] = sub[i] * 2;
    return list;
  endfunction
  localparam bit [2:0][7:0] SUB = {8'd7, 8'd5, 8'd3};
  localparam bit [2:0][7:0] D1 = dbl(SUB);
  assign o[0] = D1[0]; assign o[1] = D1[2];
  assign n = 0;
endmodule

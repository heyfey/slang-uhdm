module dut (output logic [7:0] o [2], output logic [31:0] n);
  typedef bit [2:0][7:0] loc_t;
  function automatic bit [2:0][7:0] acc(bit [2:0][7:0] sub);
    bit [2:0][7:0] list;
    for (int i = 0; i < 3; ++i) begin
      if (i == 0) list[i] = 0;
      else        list[i] = sub[i-1] + list[i-1];
    end
    return list;
  endfunction
  localparam bit [2:0][7:0] SUB = {8'd7, 8'd5, 8'd3};
  localparam bit [2:0][7:0] A1 = acc(SUB);
  assign o[0] = A1[0]; assign o[1] = A1[2];
  assign n = 0;
endmodule

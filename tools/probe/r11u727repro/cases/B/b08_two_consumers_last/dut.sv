module dut (output logic [15:0] o0, output logic [15:0] o1);
  localparam bit [3:0][15:0] SUB = {16'd1, 16'd2, 16'd3, 16'd4};
  function automatic bit [3:0][15:0] g1(bit [3:0][15:0] s);
    return s;
  endfunction
  function automatic bit [3:0][15:0] g2(bit [3:0][15:0] t);
    return t;
  endfunction
  localparam bit [3:0][15:0] OFF = g1(SUB);
  localparam bit [3:0][15:0] OFF2 = g2(SUB);
  assign o0 = OFF[0];
  assign o1 = OFF2[0];
endmodule

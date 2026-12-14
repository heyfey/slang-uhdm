module dut (output logic [15:0] o0, o1);
  localparam bit [3:0][15:0] SUB = {16'd1, 16'd2, 16'd3, 16'd4};
  function automatic bit [3:0][15:0] g1(bit [3:0][15:0] s);
    return s;
  endfunction
  function automatic bit [3:0][15:0] g2(logic [3:0][15:0] s);
    return s;
  endfunction
  localparam bit [3:0][15:0] B = g2(SUB);
  localparam bit [3:0][15:0] A = g1(SUB);
  assign o0 = A[0];
  assign o1 = B[1];
endmodule

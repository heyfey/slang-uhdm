module dut (output logic [15:0] o0, o1);
  localparam bit [3:0][15:0] SUB = {16'd1, 16'd2, 16'd3, 16'd4};
  function automatic bit [3:0][15:0] g(int k, bit [3:0][15:0] s);
    return s << k;
  endfunction
  localparam bit [3:0][15:0] A = g(.s(SUB), .k(1));
  assign o0 = A[0];
  assign o1 = A[1];
endmodule

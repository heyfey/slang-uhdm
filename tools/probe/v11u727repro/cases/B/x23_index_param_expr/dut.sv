module dut (output logic [15:0] o0);
  localparam int K = 1;
  localparam bit [3:0][15:0] SUB = {16'd1, 16'd2, 16'd3, 16'd4};
  function automatic bit [3:0][15:0] g(bit [3:0][15:0] s);
    return s;
  endfunction
  localparam bit [3:0][15:0] A = g(SUB);
  assign o0 = A[K + 1];
endmodule

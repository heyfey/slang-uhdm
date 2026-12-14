module dut (output logic [15:0] o0, o1);
  localparam bit [3:0][15:0] SUB = {16'd1, 16'd2, 16'd3, 16'd4};
  function automatic bit [3:0][15:0] g(bit [3:0][15:0] s, logic [3:0][15:0] t);
    return s ^ t;
  endfunction
  localparam bit [3:0][15:0] A = g(SUB, SUB);
  assign o0 = A[0];
  assign o1 = A[1];
endmodule

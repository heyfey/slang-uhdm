module dut (output logic [15:0] o [2]);
  localparam bit [3:0][15:0] SUB = {16'd1, 16'd2, 16'd3, 16'd4};
  function automatic bit [3:0][15:0] g(bit [3:0][15:0] s);
    return s;
  endfunction
  localparam bit [3:0][15:0] A = g(SUB);
  for (genvar i = 0; i < 2; i++) begin : gg
    assign o[i] = A[i];
  end
endmodule

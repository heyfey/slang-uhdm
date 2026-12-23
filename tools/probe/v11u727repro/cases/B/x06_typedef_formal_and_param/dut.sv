module dut (output logic [15:0] o0, o1);
  typedef bit [3:0][15:0] tab_t;
  localparam tab_t SUB = {16'd1, 16'd2, 16'd3, 16'd4};
  function automatic tab_t g(tab_t s);
    return s;
  endfunction
  localparam tab_t A = g(SUB);
  assign o0 = A[0];
  assign o1 = A[1];
endmodule

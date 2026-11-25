package p;
  localparam int A [2] = '{1, 2};
  function automatic int g(int x [2]);
    g = x[0] + x[1];
  endfunction
  localparam int R = g(A);
endpackage
module dut (output logic [7:0] o);
  assign o = 8'd0;
endmodule

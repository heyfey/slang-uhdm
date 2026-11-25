package p;
  localparam int unsigned K = 5;
  function automatic int unsigned f(int unsigned a, int unsigned b);
    f = a + b;
  endfunction
  localparam int unsigned R = f(2, K);
endpackage
module dut (output logic [7:0] o);
  assign o = 8'd0;
endmodule

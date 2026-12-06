package p;
  function automatic int unsigned f(int unsigned x, int unsigned y);
    f = x + y;
  endfunction
endpackage
module dut(output logic [31:0] o);
  localparam int unsigned C = p::f(5, 32);
  assign o = 0;
endmodule

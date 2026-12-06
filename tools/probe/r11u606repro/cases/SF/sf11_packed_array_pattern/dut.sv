package p;
  function automatic logic [1:0][31:0] f(int unsigned x, int unsigned y);
    f = '{x, y};
  endfunction
endpackage
module dut(output logic [31:0] o);
  localparam logic [1:0][31:0] C = p::f(5, 32);
  assign o = 0;
endmodule

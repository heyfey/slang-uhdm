package p;
  localparam int unsigned A = 3;
  localparam int unsigned Min = A + 1;
  function automatic int unsigned f(int unsigned a, int unsigned o);
    f = a + o;
  endfunction
  localparam int unsigned R = f(2, Min);
endpackage
module dut (output logic [7:0] o);
  assign o = p::R;
endmodule

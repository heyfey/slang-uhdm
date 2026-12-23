package up;
  function automatic logic [7:0] vb(integer value);
    return value - 16;
  endfunction
endpackage
package ep;
  parameter int N = 21;
  parameter int W = up::vb(N);
endpackage
module dut import ep::*; (output logic [W-1:0] o);
  assign o = '0;
endmodule

package up;
  function automatic int unsigned vb(integer value);
    return $clog2(value);
  endfunction
endpackage
package ep;
  parameter int N = 21;
  parameter int W = up::vb(N);
endpackage
module dut import ep::*; (output logic [W-1:0] o);
  assign o = '0;
endmodule

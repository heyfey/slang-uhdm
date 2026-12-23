package up;
  function automatic integer vb(integer value);
    return $clog2(value);
  endfunction
endpackage
package ep;
  parameter int N = 21;
  parameter int W = up::vb(N);
endpackage
module dut (output logic [3:0] o);
  logic [ep::W-1:0] q;
  assign o = q[3:0];
endmodule

package up;
  function automatic integer lg(integer value);
    return $clog2(value);
  endfunction
  function automatic integer vb(integer value);
    vb = lg(value);
  endfunction
endpackage
package ep;
  parameter int W = up::vb(21);
endpackage
module dut (output logic [3:0] o);
  logic [ep::W-1:0] q;
  assign o = q[3:0];
endmodule

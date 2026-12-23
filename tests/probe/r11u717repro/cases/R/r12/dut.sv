package up;
  function automatic integer vb(integer value);
    return $clog2(value);
  endfunction
endpackage
module dut (output logic [3:0] o);
  parameter int W = up::vb(21);
  logic [W-1:0] q;
  assign o = q[3:0];
endmodule

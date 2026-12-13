package up;
  function automatic logic [7:0] vb(integer value);
    return value - 16;
  endfunction
endpackage
package ep;
  parameter int W = up::vb(21);
endpackage
module dut (output logic [3:0] o);
  logic [ep::W-1:0] q;
  assign o = q[3:0];
endmodule

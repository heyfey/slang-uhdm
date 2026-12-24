package prim_util_pkg;
  function automatic integer vbits(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage
module top (output logic [7:0] o);
  localparam int unsigned N = 1;
  localparam int unsigned L = prim_util_pkg::vbits(N);
  assign o = 8'(L);
endmodule

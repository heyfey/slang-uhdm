package top_racl_pkg;
  function automatic integer vbits(integer value);
    return 1;
  endfunction
  parameter int unsigned N = 1;
  parameter int unsigned L = vbits(N);
endpackage
module top (output logic [7:0] o);
  assign o = 8'(top_racl_pkg::L);
endmodule

package u;
  function automatic integer vbits(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage
module dut #(parameter int unsigned L = 1) (output logic [7:0] y);
  localparam int unsigned W = u::vbits(L);
  assign y = W;
endmodule

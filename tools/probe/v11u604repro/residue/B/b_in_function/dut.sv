module top (output logic [31:0] o);
  function automatic int f(); return $bits(struct packed { logic [3:0] a; logic b; }); endfunction
  assign o = f();
endmodule

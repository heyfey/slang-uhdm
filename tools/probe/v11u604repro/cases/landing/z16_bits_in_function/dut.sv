module top (output logic [7:0] o);
  function automatic int f();
    return $bits(struct packed { byte a; logic [2:0] b; });
  endfunction
  assign o = f();
endmodule

module top(output logic [31:0] o);
  typedef logic [4:0] t_t;
  function automatic int f(); return $size(t_t); endfunction
  assign o = f();
endmodule

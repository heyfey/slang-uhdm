module top(output logic [63:0] o);
  function automatic real f(); return 2.0; endfunction
  assign o = f() * 1000;
endmodule

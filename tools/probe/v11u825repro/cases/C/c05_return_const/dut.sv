module top(output logic [31:0] o);
  function automatic int f(); return $size(logic [4:0]); endfunction
  localparam int P = f();
  assign o = P;
endmodule

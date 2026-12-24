package p;
  function automatic int f(); return $size(logic signed [5:0]); endfunction
endpackage
module top(output logic [31:0] o);
  initial o = p::f();
endmodule

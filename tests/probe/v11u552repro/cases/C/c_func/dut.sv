parameter int A = 5;
module top(output logic o);
  function automatic int f(); localparam int M = A; return 0; endfunction
  assign o = 1'b0;
endmodule

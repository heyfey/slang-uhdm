module child #(parameter int A = 1, parameter bit B = 1) (output logic o);
  function automatic int f(int v); return v - 1; endfunction
  localparam bit X = f(A) && B;
  assign o = B;
endmodule
module top (output logic o);
  child u_c (.o(o));
endmodule

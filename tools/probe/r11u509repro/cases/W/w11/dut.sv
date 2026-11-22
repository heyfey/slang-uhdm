module dut #(w_p) (input [w_p-1:0] a, output logic [w_p-1:0] o);
  function automatic logic [w_p-1:0] f(input logic [w_p-1:0] x);
    return w_p'(x + 1);
  endfunction
  assign o = f(a);
endmodule
module top; endmodule

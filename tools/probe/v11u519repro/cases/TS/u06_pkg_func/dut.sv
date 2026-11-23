package p;
  function automatic [7:0] f;
    input signed [7:0] a;
    f = a - 1;
  endfunction
endpackage
module dut(input logic [7:0] x, output logic [7:0] id);
  always_comb id = p::f(x);
endmodule

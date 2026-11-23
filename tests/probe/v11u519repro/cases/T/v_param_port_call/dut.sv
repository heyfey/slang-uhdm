package p;
  function automatic int f(input int x);
    return x + 10;
  endfunction
endpackage
module dut #(parameter int P = p::f(1)) (output logic [7:0] y);
  assign y = 8'd1;
endmodule

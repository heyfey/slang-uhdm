module dut #(parameter int P = f(3)) (input logic [7:0] a, output logic [7:0] y);
  function automatic int f(input int x);
    return x * 2;
  endfunction
  assign y = P + a;
endmodule

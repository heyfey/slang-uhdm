module dut(input logic [7:0] x, output logic [7:0] id);
  function signed [7:0] ident;
    input signed [1:0][3:0] a;
    ident = a;
  endfunction
  always_comb id = ident(x);
endmodule

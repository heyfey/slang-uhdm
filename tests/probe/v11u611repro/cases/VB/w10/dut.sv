module dut #(parameter int W = 8) (input logic [W-1:0] a [2], output logic [W-1:0] y);
  function automatic logic [W-1:0] get(input logic [W-1:0] t [2]);
    return t[1][0+:W/2];
  endfunction
  assign y = get(a);
endmodule

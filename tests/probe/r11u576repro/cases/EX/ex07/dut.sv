module dut (input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] inc(logic [3:0] x); return x + 4'd1; endfunction
  assign y = inc(a) ^ 4'd9;
endmodule

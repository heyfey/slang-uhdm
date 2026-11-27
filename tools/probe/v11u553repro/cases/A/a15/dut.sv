// 65-bit local (abstains above 64)
module dut (output logic [64:0] y);
  function automatic logic [64:0] f(logic [7:0] g);
    logic [64:0] d;
    d = '0;
    d[64:57] = g;
    return d;
  endfunction
  assign y = f(8'hA5);
endmodule

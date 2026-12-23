module dut(input logic [3:0] arr [4], output logic [3:0] x);
  function automatic logic [3:0] f(input logic [3:0] a [4]);
    return a.xor() with (item.index[0] ? item : 4'h0);
  endfunction
  always_comb x = f(arr);
endmodule

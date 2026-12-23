module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] g);
    logic [1:0] a, b;
    a[0] = g[3]; b[0] = g[1]; a[1] = g[2]; b[1] = g[0];
    return {a, b};
  endfunction
  assign y = f(4'b1100);
endmodule

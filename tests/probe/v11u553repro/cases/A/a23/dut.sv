// select read of the return variable, and read after write
module dut (output logic [3:0] y);
  function automatic logic [7:0] g(logic [7:0] v);
    g = v;
    g[0] = 1'b0;
  endfunction
  function automatic logic [3:0] f(logic [7:0] v);
    logic [7:0] t;
    t = g(v);
    t[7] = 1'b1;
    return t[3:0];
  endfunction
  assign y = f(8'h0F);
endmodule

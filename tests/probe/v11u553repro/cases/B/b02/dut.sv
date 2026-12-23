module dut (output logic [3:0] y);
  function automatic logic [3:0] h(logic [3:0] v);
    return v ^ 4'b0001;
  endfunction
  function automatic logic [3:0] f(logic [3:0] g);
    logic [3:0] d;
    d[3:2] = g[1:0];
    d[1:0] = g[3:2];
    return h(d);
  endfunction
  assign y = f(4'b0110);
endmodule

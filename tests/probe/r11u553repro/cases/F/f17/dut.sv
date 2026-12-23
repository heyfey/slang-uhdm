// a BIN value handed through a second function's return
module dut (output logic [3:0] y);
  function automatic logic [3:0] g(logic [7:0] v);
    return v[5:2];
  endfunction
  function automatic logic [3:0] f(logic [7:0] v);
    logic [3:0] r;
    r = g(v);
    return r;
  endfunction
  assign y = f(8'h3C);
endmodule

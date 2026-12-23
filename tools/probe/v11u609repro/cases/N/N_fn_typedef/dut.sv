module dut(input logic [7:0] d, output logic [2:0] o);
  logic [2:0] q;
  function automatic logic [2:0] f;
    input logic [7:0] v;
    typedef logic [2:0] t3;
    t3 e;
    logic [2:0] r;
    e[0] = v[1];
    r = e;
    return r;
  endfunction
  assign o = f(d);
endmodule

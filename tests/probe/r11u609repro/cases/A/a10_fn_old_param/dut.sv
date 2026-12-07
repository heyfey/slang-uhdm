module dut(input logic [7:0] d, output logic [2:0] o);
  function automatic logic [2:0] f;
    input logic [7:0] v;
    parameter P = 1;
    logic [2:0] e;
    logic [2:0] r;
    e[0] = v[0];
    r = e;
    return r;
  endfunction
  assign o = f(d);
endmodule

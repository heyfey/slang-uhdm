module dut(input logic [7:0] d, output logic [2:0] o);
  function automatic logic [2:0] f;
    input logic [7:0] v;
    logic [2:0] e;
    logic [2:0] g;
    e[1:0] = v[1:0];
    e[2] = v[2];
    g = e ^ 3'b1;
    return g;
  endfunction
  assign o = f(d);
endmodule

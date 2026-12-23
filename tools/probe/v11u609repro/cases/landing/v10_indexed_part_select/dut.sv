module dut (input logic [7:0] d, output logic [3:0] o);
  function automatic logic [3:0] f(input logic [7:0] v);
    logic [3:0] e;
    logic [3:0] r;
    e = 4'h0;
    e[1 +: 2] = v[1:0];
    r = e + 4'h1;
    return r;
  endfunction
  assign o = f(d);
endmodule

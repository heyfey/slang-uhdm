module dut (input logic [7:0] d, output logic [2:0] o, o2);
  function automatic logic [2:0] f(input logic [7:0] v);
    logic [2:0] e;
    e = 3'b0;
    e[0] = v[1];
    if (e != 3'b0) return 3'b1;
    return e;
  endfunction
  function automatic logic [2:0] g(input logic [7:0] v);
    logic [2:0] e;
    e = v[2:0];
    if (e != 3'b0) return 3'b1;
    return e;
  endfunction
  assign o = f(d);
  assign o2 = g(d);
endmodule

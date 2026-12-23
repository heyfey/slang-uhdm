module dut (input logic [7:0] d, output logic [2:0] o);
  function automatic logic [2:0] f(input logic [7:0] v);
    logic [2:0] e;
    logic [2:0] r;
    e = v[2:0];
    r = 3'b0;
    if (e != 3'b0) r = 3'b1;
    e[0] = v[7];
    return r | e;
  endfunction
  assign o = f(d);
endmodule

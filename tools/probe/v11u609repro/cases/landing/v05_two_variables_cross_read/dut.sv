module dut (input logic [7:0] d, output logic [2:0] o);
  function automatic logic [2:0] f(input logic [7:0] v);
    logic [2:0] x;
    logic [2:0] y;
    logic [2:0] r;
    x = 3'b0;
    y = 3'b0;
    x[0] = v[0];
    y[1] = v[1];
    r = 3'b0;
    if (x == y) r = x;
    else r = y;
    return r;
  endfunction
  assign o = f(d);
endmodule

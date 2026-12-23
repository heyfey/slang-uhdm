module dut(input logic [7:0] d, output logic [2:0] o);
  function automatic logic [2:0] f(input logic [7:0] v);
    logic [2:0] r;
    r = 3'b0;
    v[0] = 1'b1;
    if (v != 8'b0) r = 3'b1;
    return r;
  endfunction
  assign o = f(d);
endmodule

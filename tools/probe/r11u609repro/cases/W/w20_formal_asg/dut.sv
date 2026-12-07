module dut(input logic [7:0] d, output logic [2:0] o);
  function automatic logic [2:0] f(input logic [7:0] v);
    logic [2:0] r;
    v[0] = 1'b1;
    r = v;
    return r;
  endfunction
  assign o = f(d);
endmodule

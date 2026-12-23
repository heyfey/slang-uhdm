module dut (input logic [7:0] d, output logic [2:0] o);
  function automatic logic [2:0] f(input logic [7:0] v);
    f = 3'b0;
    f[0] = v[0];
    if (f != 3'b0) f = ~f;
  endfunction
  assign o = f(d);
endmodule

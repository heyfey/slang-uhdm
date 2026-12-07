module dut(input logic [7:0] d, output logic [7:0] o);
  function automatic logic [7:0] f(input logic [7:0] v);
    v[1:0] = 2'b0;
    v[2] = 1'b1;
    return v;
  endfunction
  assign o = f(d);
endmodule

module leaf (input logic [7:0] d, output logic [2:0] o);
  function automatic logic [2:0] f(input logic [7:0] v);
    logic [2:0] e;
    logic [2:0] r;
    e = 3'b0;
    e[0] = v[1];
    r = e;
    if (e != 3'b0) r = 3'b1;
    return r;
  endfunction
  assign o = f(d);
endmodule
module dut (input logic [7:0] d, output logic [2:0] o, o2);
  leaf a (.d(d), .o(o));
  leaf b (.d(~d), .o(o2));
endmodule

interface ifc;
  function automatic logic [2:0] f;
    input logic [7:0] v;
    logic [2:0] e;
    e[0] = v[1];
    return e;
  endfunction
endinterface
module dut(input logic [7:0] d, output logic [2:0] o);
  ifc i();
  assign o = i.f(d);
endmodule

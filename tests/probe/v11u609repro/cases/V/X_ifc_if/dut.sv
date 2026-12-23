interface ifc;
  logic [7:0] d;
  function automatic logic [2:0] f(input logic [7:0] v);
    logic [2:0] e;
    logic [2:0] r;
    r = 3'b0;
    begin
      e[0] = v[1];
      if (e != '0) r = 3'b1;
    end
    return r;
  endfunction
endinterface
module dut(input logic [7:0] d, output logic [2:0] o);
  ifc i();
  assign i.d = d;
  assign o = i.f(d);
endmodule

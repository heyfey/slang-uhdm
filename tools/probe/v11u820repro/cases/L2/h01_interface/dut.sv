interface ifc;
  logic [31:0] o;
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  assign o = f(1);
endinterface
module top (output logic [31:0] o);
  ifc u();
  assign o = u.o;
endmodule

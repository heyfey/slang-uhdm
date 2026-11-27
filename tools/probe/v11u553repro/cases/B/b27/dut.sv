interface ifc;
  function automatic logic [3:0] f(logic [3:0] g);
    logic [3:0] d;
    d[3:2] = g[1:0];
    d[1:0] = g[3:2];
    return d;
  endfunction
  logic [3:0] w;
  assign w = f(4'b0011);
endinterface
module dut (output logic [3:0] y);
  ifc i ();
  assign y = i.w;
endmodule

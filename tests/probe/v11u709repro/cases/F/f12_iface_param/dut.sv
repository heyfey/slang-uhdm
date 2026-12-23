package pk;
  function automatic int f(input int n);
    return 32'd14;
  endfunction
endpackage
interface ifc;
  parameter int P = pk::f(1);
  logic [P-1:0] v;
endinterface
module dut (output logic [13:0] s);
  ifc i ();
  assign s = i.v;
endmodule

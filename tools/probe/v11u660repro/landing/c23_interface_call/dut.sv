interface ifc;
  function automatic int f(int a, int b = 3);
    return a + b;
  endfunction
  logic [31:0] v;
  assign v = f(2);
endinterface
module top(output logic [31:0] o);
  ifc i ();
  assign o = i.v;
endmodule

interface ifc;
  function automatic int f(int a);
    return a + 3;
  endfunction
  localparam logic [7:0] P = f(1);
  logic [31:0] v;
  assign v = P;
endinterface
module top(output logic [31:0] o);
  ifc i ();
  assign o = i.v;
endmodule

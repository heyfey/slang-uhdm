interface ifc(input logic [7:0] a);
  logic [31:0] o;
  assign o = f(a);
  function automatic int f(logic [7:0] address);
    return 1'b1;
  endfunction
endinterface
module dut(input logic [7:0] a, output logic [31:0] o);
  ifc i(.a(a));
  assign o = i.o;
endmodule

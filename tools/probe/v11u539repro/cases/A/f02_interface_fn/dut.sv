// loop function inside an interface, folded in the interface's cont assign
interface ifc;
  logic [7:0] v;
  function logic [7:0] f(input [7:0] d);
    f = 8'd1;
    for (int i = 0; i < 3; i++) f = f + 8'd1;
  endfunction
  assign v = f(1);
endinterface
module dut (output [7:0] y);
  ifc i0 ();
  assign y = i0.v;
endmodule

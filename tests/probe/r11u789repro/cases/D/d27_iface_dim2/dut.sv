// pass 789 grid D: d02 in an interface
interface ifc;
  logic [3:0] d [5];
  wire [7:0] w = $high(d, 2);
endinterface
module dut (output logic [7:0] o);
  ifc u();
  assign o = u.w;
endmodule

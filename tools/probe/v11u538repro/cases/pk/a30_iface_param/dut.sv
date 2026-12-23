package p;
  parameter logic [3:0] A [2] = '{4'h1, 4'h2};
endpackage
interface ifc #(parameter logic [3:0] P [2] = p::A);
  logic [3:0] v;
  assign v = P[0];
endinterface
module dut (output logic [3:0] y);
  ifc i ();
  assign y = i.v;
endmodule

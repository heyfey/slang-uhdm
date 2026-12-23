package p;
  parameter logic [7:0] W = 8'({4'h1, 4'h2});
endpackage
interface bus;
  import p::*;
  logic [7:0] d;
  assign d = W;
endinterface
module dut(output logic [7:0] o);
  bus b();
  assign o = b.d;
endmodule

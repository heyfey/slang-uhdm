interface bus;
  logic [3:-2] d;
endinterface
module dut (input logic [5:0] s, output logic [5:0] w);
  bus u();
  assign u.d = s;
  assign w = u.d;
endmodule

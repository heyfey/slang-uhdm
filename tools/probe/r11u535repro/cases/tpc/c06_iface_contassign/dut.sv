interface bus #(parameter type T = logic [7:0]) (input logic [31:0] a);
  T d;
  assign d = T'(a);
endinterface
module dut(input logic [31:0] a, output logic [7:0] y);
  bus b(.a(a));
  assign y = b.d;
endmodule
